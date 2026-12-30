Module: deft-test-suite

define test test-find-release ()
  let versions = #("1.0.0", "2.0.0", "2.0.1", "2.1.0", "2.2.2", "3.0.0", "5.9.9");
  let package = make-test-package("p", versions: versions);
  local
    method find (v)
      let rel = find-release(package, string-to-version(v));
      rel & rel.release-version.version-to-string
    end;
  assert-false(find("4.0.0"));
  assert-false(find("3.0.1"));
  assert-false(find("3.1.0"));
  assert-false(find("1.0.1"));

  assert-equal("3.0.0", find("3.0.0"));
  assert-equal("2.1.0", find("2.1.0"));
  assert-equal("2.2.2", find("2.1.1"));
  assert-equal("2.0.0", find("2.0.0"));
  assert-equal("5.9.9", find("5.8.0"));
end test;

// A branch version isn't in the catalog. Its release is based on the latest numbered
// release.
define test test-find-branch-release ()
  let package = make-test-package("p",
                                  versions: #("1.0.0", "2.0.0"),
                                  dependencies: #("strings@1.0"));
  let latest = find-release(package, string-to-version("2.0.0"));
  let release = find-release(package, string-to-version("my-branch"));
  assert-equal("p@my-branch", release-to-string(release));
  assert-equal(latest.release-dependencies, release.release-dependencies);
  assert-equal(latest.release-url, release.release-url);
  assert-equal(latest.release-license, release.release-license);
end test;
