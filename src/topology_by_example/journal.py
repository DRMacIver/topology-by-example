"""Loader, validator, and release-immutability checks for the Topology by Example journal."""
from __future__ import annotations

import re
import subprocess
from dataclasses import dataclass
from pathlib import Path

from .yaml_load import safe_load_yaml

JOURNAL_ID_RE = re.compile(r"^TBE-J-(\d{5})$")
SEMVER_RE = re.compile(r"^(\d+)\.(\d+)\.(\d+)$")
DATE_RE = re.compile(r"^\d{4}-\d{2}-\d{2}$")


class JournalError(Exception):
    """Invalid journal metadata, missing release PDF, or broken immutability invariant."""


@dataclass(frozen=True)
class JournalContributor:
    name: str
    role: str
    github: str | None = None
    bib_role: str = "contributor"


@dataclass(frozen=True)
class JournalRelease:
    version: str
    date: str
    summary: str
    pdf: str  # relative to paper directory, e.g. releases/TBE-J-00001-v1.0.0.pdf
    pdf_src: Path | None  # resolved path on disk if present
    pdf_href: str  # site-relative href, e.g. journal/00001/TBE-J-00001-v1.0.0.pdf
    bib_href: str  # site-relative href, e.g. journal/00001/TBE-J-00001-v1.0.0.bib


@dataclass(frozen=True)
class JournalPaper:
    id: str  # e.g. TBE-J-00001
    number: str  # e.g. 00001
    slug: str  # e.g. van-douwen-cellularity
    dir_name: str  # e.g. 00001-van-douwen-cellularity
    title: str
    short_title: str
    version: str
    date: str
    domain: str
    models: tuple[str, ...]
    contributors: tuple[JournalContributor, ...]
    byline: str | None
    open_problems: tuple[str, ...]
    spaces: tuple[str, ...]
    lean_declarations: tuple[str, ...]
    abstract: str
    summary: str
    novelty_note: str
    versions: tuple[JournalRelease, ...]
    source_dir: Path
    article_md: Path
    tex_main: Path

    @property
    def page_href(self) -> str:
        return f"journal/{self.number}/index.html"

    @property
    def latest_release(self) -> JournalRelease:
        return self.versions[0]

    @property
    def pdf_href(self) -> str | None:
        rel = self.latest_release
        return rel.pdf_href if rel.pdf_src is not None else None

    @property
    def display_byline(self) -> str:
        if self.byline:
            return self.byline
        return ", ".join(self.models) if self.models else "Topology by Example AI"

    @property
    def contributor_note(self) -> str:
        if not self.contributors:
            return ""
        parts = [f"{c.role.rstrip('.')}: {c.name}" for c in self.contributors]
        return "; ".join(parts) + " (not involved in authoring this paper)."

    @property
    def bib_href(self) -> str:
        return f"journal/{self.number}/{self.id}.bib"

    @property
    def bibtex_key(self) -> str:
        return self.id

    def _models_plain(self) -> str:
        if not self.models:
            return "Topology by Example AI"
        if len(self.models) == 1:
            return self.models[0]
        if len(self.models) == 2:
            return f"{self.models[0]} and {self.models[1]}"
        return ", ".join(self.models[:-1]) + f", and {self.models[-1]}"

    def plain_citation(
        self,
        *,
        version: str | None = None,
        date: str | None = None,
        site_url: str = "https://topologybyexample.com",
    ) -> str:
        ver = version or self.version
        dt = date or self.date
        url = f"{site_url.rstrip('/')}/journal/{self.number}/"
        contrib = f" {self.contributor_note}" if self.contributor_note else ""
        return (
            f"{self._models_plain()}, \"{self.title}\", Topology by Example, "
            f"Article {self.id}, v{ver} ({dt}). AI-authored; Lean 4 verified.{contrib} {url}"
        )

    def bibtex(
        self,
        *,
        version: str | None = None,
        date: str | None = None,
        site_url: str = "https://topologybyexample.com",
    ) -> str:
        ver = version or self.version
        dt = date or self.date
        year = dt[:4]
        author_parts = [f"{{{m}}}" for m in self.models] if self.models else ["{Topology by Example AI}"]
        author_str = " and ".join(author_parts)
        contrib_note = ""
        if self.contributors:
            parts = [f"{c.role.rstrip('.')}: {c.name}" for c in self.contributors]
            contrib_note = f"; {'; '.join(parts)} (not involved in authoring the paper)"
        url = f"{site_url.rstrip('/')}/journal/{self.number}/"
        return (
            f"@article{{{self.bibtex_key},\n"
            f"  author  = {{{author_str}}},\n"
            f"  title   = {{{{{self.title}}}}},\n"
            f"  journal = {{Topology by Example}},\n"
            f"  year    = {{{year}}},\n"
            f"  number  = {{{self.id}}},\n"
            f"  note    = {{Version {ver} ({dt}); AI-authored; Lean 4 verified{contrib_note}}},\n"
            f"  url     = {{{url}}}\n"
            f"}}\n"
        )


def parse_semver(version: str) -> tuple[int, int, int]:
    m = SEMVER_RE.fullmatch(str(version).strip())
    if not m:
        raise JournalError(f"Invalid semver version {version!r}; expected MAJOR.MINOR.PATCH")
    return int(m.group(1)), int(m.group(2)), int(m.group(3))


def parse_paper_id(paper_id: str) -> str:
    m = JOURNAL_ID_RE.fullmatch(str(paper_id).strip())
    if not m:
        raise JournalError(f"Invalid journal paper id {paper_id!r}; expected TBE-J-NNNNN")
    return m.group(1)


def _validate_date(value: str, ctx: str) -> str:
    s = str(value).strip()
    if not DATE_RE.fullmatch(s):
        raise JournalError(f"{ctx}: invalid ISO date {value!r}; expected YYYY-MM-DD")
    return s


def load_journal_paper(yml_path: Path, *, require_pdfs: bool = False) -> JournalPaper:
    pdir = yml_path.parent
    raw = safe_load_yaml(yml_path.read_text(encoding="utf-8"))
    if not isinstance(raw, dict):
        raise JournalError(f"{yml_path}: expected a YAML mapping")

    paper_id = str(raw.get("id", "")).strip()
    number = parse_paper_id(paper_id)
    slug = str(raw.get("slug", "")).strip()
    if not slug or not re.fullmatch(r"[a-z0-9][a-z0-9-]*", slug):
        raise JournalError(f"{yml_path}: invalid slug {slug!r}")
    expected_dir = f"{number}-{slug}"
    if pdir.name != expected_dir:
        raise JournalError(f"{yml_path}: directory {pdir.name!r} must match {expected_dir!r}")

    title = str(raw.get("title", "")).strip()
    if not title:
        raise JournalError(f"{yml_path}: missing title")
    short_title = str(raw.get("short_title", title)).strip() or title
    version = str(raw.get("version", "")).strip()
    parse_semver(version)
    date = _validate_date(str(raw.get("date", "")), f"{yml_path} date")
    domain = str(raw.get("domain", "")).strip()
    if not domain:
        raise JournalError(f"{yml_path}: missing domain")

    models_raw = raw.get("models") or []
    if not isinstance(models_raw, list) or not models_raw:
        raise JournalError(f"{yml_path}: models must be a non-empty list of AI model names")
    models = tuple(str(m).strip() for m in models_raw if str(m).strip())

    contribs: list[JournalContributor] = []
    for item in raw.get("contributors") or []:
        if not isinstance(item, dict) or not item.get("name"):
            raise JournalError(f"{yml_path}: invalid contributor entry {item!r}")
        role = str(item.get("role", "Contributed the solution")).strip()
        default_bib_role = "director" if "direct" in role.lower() else "contributor"
        bib_role = str(item.get("bib_role", default_bib_role)).strip() or default_bib_role
        contribs.append(JournalContributor(
            name=str(item["name"]).strip(),
            role=role,
            github=str(item["github"]).strip() if item.get("github") else None,
            bib_role=bib_role,
        ))

    byline_raw = raw.get("byline")
    byline = str(byline_raw).strip() if byline_raw else None

    open_problems = tuple(str(x).strip() for x in (raw.get("open_problems") or []) if str(x).strip())
    spaces = tuple(str(x).strip() for x in (raw.get("spaces") or []) if str(x).strip())
    lean_declarations = tuple(str(x).strip() for x in (raw.get("lean_declarations") or []) if str(x).strip())
    if not lean_declarations:
        raise JournalError(f"{yml_path}: lean_declarations must be a non-empty list")

    abstract = str(raw.get("abstract", "")).strip()
    if not abstract:
        raise JournalError(f"{yml_path}: missing abstract")
    summary = str(raw.get("summary", "")).strip() or abstract
    novelty_note = str(raw.get("novelty_note", "")).strip()

    versions_raw = raw.get("versions") or []
    if not isinstance(versions_raw, list) or not versions_raw:
        raise JournalError(f"{yml_path}: versions must be a non-empty list")
    releases: list[JournalRelease] = []
    seen_vers: set[str] = set()
    for vitem in versions_raw:
        if not isinstance(vitem, dict):
            raise JournalError(f"{yml_path}: invalid version entry {vitem!r}")
        ver = str(vitem.get("version", "")).strip()
        parse_semver(ver)
        if ver in seen_vers:
            raise JournalError(f"{yml_path}: duplicate version {ver!r}")
        seen_vers.add(ver)
        vdate = _validate_date(str(vitem.get("date", "")), f"{yml_path} versions[{ver}].date")
        vsum = str(vitem.get("summary", "")).strip()
        default_pdf = f"releases/{paper_id}-v{ver}.pdf"
        vpdf = str(vitem.get("pdf", default_pdf)).strip()
        if vpdf != default_pdf:
            raise JournalError(f"{yml_path}: version {ver} pdf must be {default_pdf!r}, got {vpdf!r}")
        pdf_path = pdir / vpdf
        if require_pdfs and not pdf_path.is_file():
            raise JournalError(f"{yml_path}: missing release PDF {pdf_path}")
        pdf_name = Path(vpdf).name
        releases.append(JournalRelease(
            version=ver,
            date=vdate,
            summary=vsum,
            pdf=vpdf,
            pdf_src=pdf_path if pdf_path.is_file() else None,
            pdf_href=f"journal/{number}/{pdf_name}",
            bib_href=f"journal/{number}/{paper_id}-v{ver}.bib",
        ))
    releases.sort(key=lambda r: parse_semver(r.version), reverse=True)
    if releases[0].version != version:
        raise JournalError(
            f"{yml_path}: latest version in versions ({releases[0].version}) "
            f"must match top-level version ({version})"
        )

    article_md = pdir / "article.md"
    tex_main = pdir / "main.tex"
    if not article_md.is_file():
        raise JournalError(f"{yml_path}: missing {article_md}")
    if not tex_main.is_file():
        raise JournalError(f"{yml_path}: missing {tex_main}")

    return JournalPaper(
        id=paper_id,
        number=number,
        slug=slug,
        dir_name=pdir.name,
        title=title,
        short_title=short_title,
        version=version,
        date=date,
        domain=domain,
        models=models,
        contributors=tuple(contribs),
        byline=byline,
        open_problems=open_problems,
        spaces=spaces,
        lean_declarations=lean_declarations,
        abstract=abstract,
        summary=summary,
        novelty_note=novelty_note,
        versions=tuple(releases),
        source_dir=pdir,
        article_md=article_md,
        tex_main=tex_main,
    )


def discover_journal_papers(journal_dir: Path, *, require_pdfs: bool = False) -> list[JournalPaper]:
    """Discover and validate all journal papers under ``journal_dir``, ordered by paper number."""
    if not journal_dir.is_dir():
        return []
    papers: list[JournalPaper] = []
    seen_ids: set[str] = set()
    for yml in sorted(journal_dir.glob("*/paper.yaml")):
        paper = load_journal_paper(yml, require_pdfs=require_pdfs)
        if paper.id in seen_ids:
            raise JournalError(f"Duplicate journal paper id {paper.id}")
        seen_ids.add(paper.id)
        papers.append(paper)
    papers.sort(key=lambda p: int(p.number))
    return papers


_SITE_METADATA_ONLY_KEYS = frozenset(
    {"summary", "open_problems", "open_problems_partial", "spaces"}
)


def _is_site_metadata_only_change(old_meta: dict[str, Any], new_meta: dict[str, Any]) -> bool:
    """Return True if ``old_meta`` and ``new_meta`` differ only in site-index metadata fields."""
    all_keys = set(old_meta) | set(new_meta)
    changed_keys = {k for k in all_keys if old_meta.get(k) != new_meta.get(k)}
    return bool(changed_keys) and changed_keys <= _SITE_METADATA_ONLY_KEYS


def check_journal_releases(base_ref: str, *, root: Path) -> list[str]:
    """Verify journal release immutability and version-bump discipline against ``base_ref``.

    Rules enforced:
    1. No existing ``journal/*/releases/*.pdf`` present in ``base_ref`` may be modified or deleted.
    2. If an existing paper's files changed since ``base_ref`` (other than pure site-index metadata
       keys in ``paper.yaml`` such as ``summary`` or cross-reference lists), its semver version must
       strictly increase, all previously listed versions must remain in ``versions``, and the new
       release PDF must exist on disk.
    3. Every paper in ``journal/`` must have its current release PDF committed on disk.
    """
    errors: list[str] = []
    journal_root = root / "journal"
    if not journal_root.is_dir():
        return []

    # 1. Existing release PDFs in base_ref are strictly immutable.
    diff_status = subprocess.run(
        ["git", "diff", "--name-status", base_ref, "HEAD", "--", "journal"],
        cwd=root, capture_output=True, text=True, check=True,
    )
    changed_files: list[str] = []
    for line in diff_status.stdout.splitlines():
        if not line.strip():
            continue
        parts = line.split("\t")
        status = parts[0]
        path = parts[-1]
        changed_files.append(path)
        if re.fullmatch(r"journal/[^/]+/releases/[^/]+\.pdf", path):
            if not status.startswith("A"):
                errors.append(
                    f"Immutable journal release PDF {path} was modified or deleted ({status}); "
                    "keep old release PDFs untouched and publish a new version instead."
                )

    # 2 & 3. Validate all papers and check version bumps for modified existing papers.
    try:
        papers = discover_journal_papers(journal_root, require_pdfs=True)
    except JournalError as exc:
        errors.append(str(exc))
        return errors

    for paper in papers:
        rel_dir = paper.source_dir.relative_to(root).as_posix()
        prefix = rel_dir + "/"
        touched = [f for f in changed_files if f.startswith(prefix)]
        if not touched:
            continue
        rel_yml = (paper.source_dir / "paper.yaml").relative_to(root).as_posix()
        base_show = subprocess.run(
            ["git", "show", f"{base_ref}:{rel_yml}"],
            cwd=root, capture_output=True, text=True,
        )
        if base_show.returncode != 0:
            # Brand-new paper not in base_ref; current PDF already checked above.
            continue

        old_meta = safe_load_yaml(base_show.stdout)
        new_meta = safe_load_yaml((paper.source_dir / "paper.yaml").read_text(encoding="utf-8"))
        if touched == [rel_yml] and _is_site_metadata_only_change(old_meta, new_meta):
            continue
        old_ver_str = str(old_meta.get("version", ""))
        try:
            old_ver = parse_semver(old_ver_str)
            new_ver = parse_semver(paper.version)
        except JournalError as exc:
            errors.append(f"{rel_dir}: {exc}")
            continue
        if new_ver <= old_ver:
            errors.append(
                f"{paper.id} ({rel_dir}) changed ({len(touched)} file(s)) without bumping "
                f"paper.yaml version (base: {old_ver_str}, head: {paper.version})."
            )
        old_versions = {str(v.get("version", "")) for v in (old_meta.get("versions") or [])}
        new_versions = {r.version for r in paper.versions}
        dropped = sorted(old_versions - new_versions)
        if dropped:
            errors.append(
                f"{paper.id} ({rel_dir}) dropped previous version(s) from paper.yaml: "
                f"{', '.join(dropped)}"
            )

    return errors
