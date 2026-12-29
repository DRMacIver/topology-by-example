# The published site (`topology_by_example.site`)

## Approved external-theorem disclosure (2 December 2026)

The owner authorized trusted, established non-topological theorem inputs with
proofs deferred. Implement a public “Deferred formalisation” index with the
first such input: each entry gives the theorem, its checked Lean statement link,
“stated formally; proof not formalised here”, a citation to its proof, and uses.
Distinguish this from independent axioms and mathematical open problems.
Dependent results must disclose these inputs; a checked deduction is not a
formal proof of its external premise. The blanket verification descriptions
below and in site templates must be qualified when this support is introduced.
No external-theorem interface or page is implemented merely by this approval.


Part of the agent guide; start at [`AGENTS.md`](../../AGENTS.md). Read this before changing the site generator, its templates or static assets.

## Incomplete sparse studies

An explicitly opted-in `sparse.allow_unresolved: true` study may be published with
unresolved candidates. This permits gaps, never unverified affirmative results:
source digests, exact carrier/property bindings, coverage and every witness must
still pass their checks. Default sparse and dense strict policies are unchanged.
Unknown candidates are informational exclusions; researched open questions remain
distinct. Complete composite recipes are checked without requiring complete
profiles on every ingredient. The ingredient matrix displays its unknown cells.

Sparse pages and browser answers distinguish examples in ZFC, additional examples
under explicit assumptions, and candidates without a resolution here. Counts use
unions of patterns across contexts, retaining the unconditional lower bound.
Each example has an individual proof link, including conditional conjunctions in
the generated SliceCheck. A one-sided conditional example is not independence.
The current seventh study has 454 / 30 / 593 in these categories and ZFC bounds
[454, 1,077]. These are a publication checkpoint, not a completed classification.

Registered sparse certificate modules use bounded Lean presentation: public
endpoint statements, an anchor/line index for every declaration, and an exact raw
source download. Internal certificate proofs are not syntax-highlighted into
HTML. Browser tests query only
the sparse candidates plus selected outside assignments, never their Boolean cube.

Ordinary modules keep the complete reading view, except (since 2026-12-05, superseding "every
other module in full") the generated check modules, those under `lean/TopologyByExample/Generated/`
(`lean_pages.COMPACT_PREFIX`: `ContentCheck`, `SliceCheck` and every `SliceCheckConditional*`
module, whatever its size; registered certificates keep their own presentation). Each gets a
compact page (`lean_pages.compact_module`): its docstrings; every declaration the site links to
shown as on a full page (docstring, highlighted statement, proof or definition collapsed, with its
links); an index of every declaration with its anchor and source line; and the exact source as a
download. "Links to" (`Site._compact_lean_modules`) means a "See it in Lean" target or a recorded
use, or a name in code or a docstring shown on any Lean page, including the declarations shown on
compact pages themselves (taken to a fixpoint: a `SliceCheck` proof that names
`…Covering02.conditionalWitness0` shows that witness, with its proof, on the shard's page). So
every link to a declaration of a compact page lands on its shown statement (tested). A shard that
nothing names shows only its docstrings and index. Measured on 2026-12-05 this took the
published output from 292 MB to 253 MB (`ContentCheck` 9.3 → 3.2 MB, `SliceCheck` 8.4 → 2.8 MB,
the conditional shard `…04` 7.7 → 0.76 MB, `…Core` 1.5 → 0.22 MB); `build --full-lean-pages` (`SiteConfig.full_lean_pages`) restores the full pages.

**Page scan.** Each rendered page is scanned for the check (ids, links, landmarks, nesting, and
with `scan_resources` what it loads) by the Rust scanner `_query.scan_html` (`check.scan_text`),
which gives the scan `html.parser` and `check._PageAndResources` give and hands any page it does
not model exactly back to them ("Rust kernels" in `docs/agents/tools.md`).

**Parallel build.** `build_site(..., jobs=N)` / `site build --jobs N` renders the pages and
parses each one for the check in N processes (`site/parallel.py`). Each page is written to a
staging directory beside the output as soon as it is rendered, and only its scan (ids and links)
is kept in memory; the staging directory replaces the output once every page has rendered. The
parent replays in page order what rendering records in the exclusions, and resolves links across pages
(`check.check_output`, whose page count is `BuildResult.checked_pages`). Output files,
exclusions and check results are the same for every N (tested on the fixture; `jobs=1` is the
old in-process path). The default is `$TBX_SITE_JOBS` if set, else the CPUs, at most 12, for a
site of at least 200 pages. Workers are forked when no other thread runs (the CLI; the Pages
workflow), sharing the computed `Site`; otherwise (a pytest-xdist worker has execnet's reader
thread) they are spawned and receive the `Site` pickled without its renderer and template
environment (`Site.__getstate__`).

**Incremental build.** `site build` (unless `--clean`) and `build_site(..., incremental=True)`
keep, under `work/site-cache/<key>/`, content digests of every build input (`site/incremental.py`:
BLAKE3 over `content/`, the package, templates, static files, `data/`, `lean/`, `notes/`,
monographs and the journal, computed in Rust with a stat cache, about 0.2 s), the pickled `Site`
and the page scans. A build whose inputs are all unchanged, with its output still in place,
returns in under a second without loading anything (`BuildResult.site` unpickles the model only
if asked for); edits to templates, static files or journal articles re-render the affected pages;
any other change rebuilds. The parsed Lean modules are kept separately
(`work/site-cache/lean-parse.pkl`, keyed on each source file's hash), so a rebuild after a content
edit does not parse the library again. The file also keeps each source's size, modification time
and hash (a stat cache, as the fingerprints have): a file with the same size and time is not read
or hashed again (175 MB otherwise, 0.3 s), unless it changed in the last two seconds. Loading it
is one `pickle.load` (0.7 s for 3,295 modules: 370,000 declaration and item objects and 120 MB of
text, about half each); the model reads every statement and proof, so nothing can be loaded
later, and a format of its own would make the same objects and strings.

While the workers render, the parent renders the native (Lean module) pages, and the data
files (`Site.write_data`, 1.3 s, measured 2026-12-20; 3.1 s before its loops over the cells, the
index of the Lean library and the writing of the JSON were Rust kernels: "Rust kernels" in
`docs/agents/tools.md`; half of it is the query data, `query_kb.compile_kb`) are written by a
forked process of their own beside
them (`_data_aside`, where workers are forked; otherwise by the parent); what that appends to the exclusions is kept after what the pages
append, as in the serial build.

**Native rendering.** Besides the Lean module pages, the Rust extension renders:

- *View pages.* A template listed in `native.VIEW_TEMPLATES` (the open-problem catalogue pages
  and the pages of its domains; the pages of the theorems, spaces, families, properties,
  constructions, axioms and cardinal functions; the bibliography) reads
  only its `view` (`v` for a space: `_space_body.html` is also a member's section of its
  family's page, which `family.html` includes once for each member's `views.space_view`): plain
  data that `site/views.py` makes from the model (`views.RECORD_VIEWS` for the pages of the
  other records), markup marked as such. `tbe_site::pages` renders it with MiniJinja; Jinja renders the same template from the
  same view where the extension is absent, so the template must stay within what both accept
  (no `site.` method calls: only `view`, `root`, `page_path`, `site.config.title`, `site.drafts`,
  `site.nav_groups` and the `notation` filter; and no key of a view named as a method of a
  dictionary, `items` or `values`, which Jinja would read as the method). To move a page across, write its view, rewrite
  the template against it, and add it to `VIEW_TEMPLATES`. A long list of a view, whose items
  are few strings in many arrangements (the examples and values on a theorem's page; the
  table rows, facts and proof sections of a space's page; a property's value on every space;
  the items of a list of theorems), is a `views.Pieces` or, where it has an item for every
  cell, markup of the cell table (below). A
  `views.Pieces` is numbers of strings of the build's `StringTable` (`site.view_strings`), which
  the renderer holds a copy of and joins itself, so the list crosses to Rust as numbers (a
  string among the numbers is the page's own: a recorded proof among the shared sections). A
  string is known in the table by everything it is made from, so a key must name every input
  (the draft label, the anchor prefix, `root`). A fragment that a site-calling macro makes
  (`views.macros`: the legend, a row of a space's cardinal functions) is made by that macro, once
  for each key. A
  build in one process makes the views first and hands them over in batches (`VIEW_BATCH`),
  so that the native renderer works on them while Python renders the other pages; what making
  a view records in the exclusions is put back where its page stands among the others. The
  renderer renders the batches in threads of its own (not the pool the Lean module pages are
  rendered in, which would take a batch up only when those pages are done).
  The rows of a long table that no other page shares (a domain's problems) are one string the
  view's maker writes, as the template's loop did. Strings a long loop asks for again are kept
  with the table under a cheaper key (`StringTable.held`: an example by its row of its study, a
  space's cells of the cardinal functions).
  The views cross to the renderer as its own values, without a copy in between
  (`PageRenderer.prepare`, `ViewTypes::value` of `rust/tbe-query-py/src/site.rs`: a dictionary
  as a `pages::ViewMap`, whose keys' texts are kept once; a `views.Pieces` as a `pages::Pieces`,
  joined where the page prints it), in the thread that made them; about a third of a second for
  the twenty thousand pages, where JSON written and read again took well over a second.

- *The cell table.* The parts of the view pages that have an item for every value of a property
  on a space (about 240,000 proof sections on the pages of the spaces alone) are not made in
  Python at all. `views.cell_table` hands the extension, once for each rendering process, the
  cells themselves (`_query.CellTable`, `rust/tbe-query-py/src/site_cells.rs`, which reads the
  builder's `Cell`s: value, status, whether explained, shown for the example only or with cases,
  the theorem and premises of a derived value's last step; the spaces with their family flags and
  the order of the lists; the properties of the tables and the others; the facts each space lists
  and shows; for each theorem whether it has side conditions), and a view holds a
  `_query.CellMarkup`: "the rows of space N", "its facts", "its proof sections", "the column of
  property P", "the spaces with fact P", "the values theorem T gives". `tbe_site::cells` writes
  the markup where the page prints it, in the renderer's threads (`Table::write`; Jinja prints the
  same through `__html__`). Whatever is made of the model's words is a *slot*, a string Python
  supplies the first time any page needs it (`views._SLOTS`, asked through `views._CellHost`
  where the view is made, so with the interpreter and in the order of the pages: a property's
  name, link and predicate phrases, a space's name, link and where its proofs are, a theorem's
  step heading, the side conditions of a step, the question an open value is asked in), and so
  is the reason of each derived value, once for each step that reads the
  same for every space (`Table::reason_key`: the theorem and premises, as `Site._reason_of`
  remembers them) and otherwise once for each cell. The table words the reasons itself
  (`tbe_site::reasons`, a port of `Site._reason`, `_step_groups`, `clauses_html`, `predicates`
  and `_and_list`, whose reference `Site.reason` is; flag `views.NATIVE_REASONS`): Python
  supplies only the model (`views._reason_model`: each side condition's clause, each theorem's
  conditions and forward clause by role, each space's operator and arguments) and, the first
  time each is needed, the forms of a property or condition (`_CellHost.words`), a space as a
  subject and a theorem's name. A step whose grouping the port does not model
  (`Model::groups` returns `None`) is asked of `_CellHost.reason` as before; on the real
  content (2026-12-20) none is: all 388,060 derived cells of the strict site are worded
  natively and identically, in 0.75 s against Python's 1.8 s for all of them. A section's parts that only Python can
  write stay Python's and travel in the view (`_SpaceCells.own`: the cases of an independent or
  conditional value, the sentence of a value proved directly with its Lean link, a recorded
  proof with its references; about 16,000 of the sections, made in the order of the page since a
  proof's prose records the links that lead nowhere). The Python builders (`_SpaceCells`,
  `_column_rows`, `_fact_spaces`, the `derived` of `theorem_view`, with `Pieces`) are the
  reference and what a build without the native view pages uses:
  `tests/test_native_site.py::test_cell_markup_matches_python_builders` compares the two on every
  record of the fixtures (and `..._on_real_spaces` on a sample of the real content), and
  `test_view_pages_match_jinja` the whole sites. To change that markup, change both. A new kind
  of slot is a constant of `tbe_site::cells`, an entry of `views._SLOTS` at its number and, if
  it is not about a property, a line of `PyCellTable::markup`, which names what it is about.

- *Pages that read the builder.* Every other template but a Lean module's (the monographs with
  the study macros of `_macros.html`, the lists, the front page, the grid, the journal, the
  problem desk, the resolved-problems log: `native.live_html`) is rendered by MiniJinja too, in
  the thread that asks for the page, from Python's own objects
  (`rust/tbe-query-py/src/site_live.rs`): `site` and the page's arguments are handed over as
  they are, and each attribute, item, call (keyword arguments included), iteration, truth value
  and comparison is asked of the object as Jinja would ask it (an attribute before an item; for
  a dictionary the item first; a set answers membership). What an object gives is a string
  (markup a safe string, as anything with `__html__`), a number, `None`, or another such object,
  and an object given back to a method is the object itself. A filter other than `length`,
  `count`, `safe` and `list` is Jinja's own function or the builder's, called
  (`Environment.call_filter`), and a method of a string is Python's; a number that is not whole
  prints as Python prints it. A Python error in a call is raised as itself. So these templates
  are unchanged and call the model as they did, and what they cost is the model's work (the ten
  monographs about a second together: deciding each study, the expressions of the examples),
  not Jinja's; they do not gain the threads the view pages have, since every question holds the
  interpreter. Where such a template looped over thousands of items, each a dozen questions,
  the builder makes the finished list instead and the template prints it: the page of a sparse
  study (`slice.html`) takes the list of the combinations that occur, the lists of the
  combinations decided otherwise and the rows of its table of spaces from
  `views_slice.made` (`Site.slice_made`, the argument `made` of the macros `study`,
  `sparse_study` and `matrix`), whose strings are made of the same builder methods; the
  macros' own loops are the reference (`views_slice.FAST` off;
  `tests/test_native_slice.py` renders the page both ways). With that, and `Site.expr_html`
  and `Site.sparse_decision` remembering what the decide control and the lists both ask, the
  ten monographs take 0.7 s of CPU where they took 1.4 s (measured 2026-12-20, one process). The macros that the makers of views call (`views.macros`: the legend, the rows
  of the cardinal functions, the references) are the same renderer's (`native.Macros`,
  `PageRenderer.call_macro`). A build therefore loads and compiles no Jinja template;
  `Site.render_html_jinja` and, with `build.NATIVE_LIVE_PAGES` and `NATIVE_VIEW_PAGES` off, the
  whole build are the reference (`tests/test_native_site.py::test_view_pages_match_jinja`
  compares every page both ways, `test_live_values_are_pythons` the reading of objects). A
  template of either kind must stay within what Jinja and MiniJinja both accept; one that is
  hot is better moved to a view, which renders in the renderer's threads.

  What making the views costs is mostly the model's last work (measured 2026-12-20, real
  content, one thread, `time.process_time` of `args()` by template, to a fifth either way on a
  shared machine: 8.1 s, of which the pages of the spaces 2.4 s, the theorems 1.9 s, the
  properties 1.0 s, the catalogue's problems 1.0 s, the families 0.7 s; before the cell table
  10.5 s, with 3.8, 2.3 and 1.4 s for the first three; after the bodies, the lists of examples
  and the catalogue's titles moved, below, 6.9 s: spaces 2.0 s, properties 1.15 s, theorems
  1.1 s, the catalogue's problems 0.9 s, families 0.75 s). What is left is not a function of the
  cells: the Markdown bodies (`Site.body`: 1.2 s, of which 0.3 s is `latex2mathml` linting the
  1,900 formulas outside `plain_tex`'s grammar, which a build with an aside process does there
  instead), the wording of the reasons (`Site._reason`, 0.5 s: 27,000 distinct groups of
  clauses among 33,000 reasons, so no table shortens it; `Site.predicates`, 3,200 distinct
  among 36,000 calls, is memoised), a theorem's statement (0.2 s), the rows of the cardinal
  functions (0.3 s, already one string per distinct row: the cost is the keys), the
  catalogue's Lean statements, prompts and citations (0.6 s), and reading the cells into
  the table (0.25 s). A later pass (2026-12-20) took out what was asked more often than it
  changes, and nothing else: against the same build before it, 6.2 s became about 5.3 s
  (spaces 1.85 to 1.55 s, theorems 1.05 to 0.8 s, the catalogue's problems 0.97 to 0.9 s, the
  families 0.8 to 0.7 s, the axioms 0.2 to 0.1 s, the bibliography 0.37 to 0.27 s; measured as
  below in forked repeats of the views alone, the least of each of several runs of both, since
  a shared machine moves either by a fifth, and with the 0.45 s of linting in both). What it
  changed: a theorem's page asks where the values it gives are only for the spaces that cite it
  (`views._derived_cited`: 150,000 addresses before); the statements are formatted as text
  where every part is markup (`build._mf`); a record's references are read once
  (`Site.references`, which the bibliography asks of every record first), and the
  bibliography labels only the places that have a reference; `Site.axiom_uses` reads one
  index of what names each axiom (`Site._axiom_mentions`); a row of a space's cardinal
  functions is written by `views._cardinal_row` and not by the macro `value_row`, its
  reference (`views.CARDINAL_ROWS`; `test_cardinal_rows_match_macro`), and what follows the
  table of a space that has nothing there is made once; the items of the side conditions of a
  step are kept by what they are made from (`views._conditions_html`); a link of a body is
  resolved once for every directory (below). What remains is flat, and it is the model's
  words and the conversions, not the assembly: of the theorems' 0.8 s, the Markdown bodies
  are 0.2 s (half of it the native conversion itself, on this thread because a link the
  build does not list is recorded in page order), the statements 0.2 s, the consequences of
  the 57 characterisations 0.1 s; of the catalogue's 0.9 s, the highlighted Lean statement is
  0.1 s, the agent's prompt 0.1 s, the history 0.04 s, and `PageRenderer.prepare` adds
  0.3 s for them (11,000 views of 60 small values and 8 kB of text each: 0.17 s for the
  small values, the rest copying the texts). Reading a record's fields natively would spare
  the dictionaries (about 0.3 s of the catalogue's and 0.15 s of the theorems') but none of
  that. The next step that would pay is to convert the bodies and highlight the catalogue's
  Lean on the renderer's threads, which needs the links a build does not list known before
  the conversion (the citations' `content_links` has them) and the exclusions put in page
  order afterwards (`parallel.py` does that for processes). The derivations of the
  conditional values on the pages of the spaces need rows under axioms that only the processes
  that found the cases derived: with `aside`, `Site._conditional_proofs_aside` makes them in
  forked processes while the model finishes (`Site.conditional_proof_html` reads them; without
  them it derives its own, as a build in one process always did). To measure, time
  `args()` of each page specification, `render_html` of those that are not view pages and
  `PageRenderer.prepare` of those that are, in one thread: a profile of
  `Site.build_pages` itself counts the waits for the interpreter lock that the native
  renderer's questions take.
- *Markdown bodies.* `Renderer.body` is one native call, `_query.body_html`
  (`rust/tbe-query-py/src/site.rs`): it takes the formulas out (`mathtext::extract_math`),
  converts with `tbe_kernels::md` (a port of the subset of Python-Markdown the content uses:
  paragraphs, headings, tight bulleted and numbered lists, emphasis including runs that could
  open or close, links), resolves the links and puts the formulas back. Python still decides
  each link: `Renderer._links` gives, for a source directory and a depth, the targets already
  resolved and the resolver for a new one (an excluded target and one with a formula in it are
  asked every time, since a build records each use of the first). It also gives the directory,
  the content root and, for the depth, the start of the tag of each content file some body
  has linked to: the native call works out where a relative link of another directory leads
  (`Pages::start`, as `posixpath.normpath` of the directory and the link) and finds it there,
  so that the 1,500 directories of the spaces' proofs do not each ask Python about the same
  theorem (`test_links_resolved_for_another_directory`). Whether a body's file is a symbolic
  link is read of its directory's listing, once (`render._plain_files`). A formula is put back
  natively when it is in the set already linted (`_VALID_TEX`) or `plain_tex` accepts it;
  otherwise the call returns the formulas and Python restores and lints as before. The
  converter returns nothing outside its subset (about one body in a thousand: backslash
  escapes, tables, nested or loose lists, raw HTML) and the body goes the old way, through
  Python-Markdown, which stays the reference: `tests/test_native_site.py` compares the
  converter, the links, the formulas and the whole body with it on random inputs.
- *Lists of a study's examples.* `_query.ExampleTable` (`tbe_site::examples`,
  `views.example_table`) reads once which theorems each example of each study uses, and makes
  the lists a theorem's page shows (`witnessed`) and those of a space's page (`items`, the
  builder's own choice of examples) as markup the renderer writes; the builder supplies an
  item's text the first time a page at that depth needs it (`_ExampleHost.example_items`).
  With it `Site.theorem_uses` is asked only for what the cell table does not hold
  (`theorem_impossible`, `theorem_cited`), and the index of examples by theorem
  (`Site.theorem_witnessed`) is made only for the reference, `views._example_pieces`, with
  which `tests/test_native_site.py` compares the lists. A new kind of markup needs a line in
  `engine::format_value` and in `PyCellMarkup.__html__`.
- *Lean code.* `tbe_kernels::leanhl` highlights a code block as `lean_pages.highlight` does:
  its fast path byte for byte, and Pygments' lexer for block comments, docstrings, strings and
  simple attributes. It hands back to Python only what it does not model (a construct never
  closed, a keyword Pygments would read as a name). It reads bytes, with one table for ASCII,
  and a thread keeps the identifiers it resolved at the last scope (`leanhl::Session`: the
  blocks of a module share a root, a namespace and its opens); the character-at-a-time form it
  replaced is the test's reference (`leanhl_ref`, compiled for `cargo test` only).
- *Catalogue notation.* `render.notation_html` renders with `_query.Notation`
  (`tbe_kernels::notation`); Python gives it the class of each character (`str.isalnum`,
  `str.isspace`), so the two cannot differ on Unicode. The plain-text form (`notation_text`,
  the catalogue's titles) is `_query.NotationText` unless the text has a `$`. `render._notation`
  is the reference of both; `tests/test_notation_native.py` compares them on the
  catalogue's strings and on mutations of them.
- *The TeX lint's common case.* `_query.plain_tex` (`tbe_kernels::texlint`) accepts a formula
  in a small grammar that `latex2mathml` is known to parse (letters, digits, the listed symbol
  commands, groups, one subscript and one superscript on an atom, a few commands with
  arguments); `render.lint_tex` and the native pages ask `latex2mathml` only about the rest
  (about one formula in thirty). It must never accept what the parser refuses:
  `tests/test_tex_lint.py` parses random formulas of the grammar, and the content's formulas
  with mutations, with `latex2mathml`. Widen the grammar only together with that test.
- *Formulas.* One forked process parses every formula of the prose with `latex2mathml` while the
  model is computed (`render.valid_formulas`); the rendering processes start from what it
  accepted (`accept_formulas`) and lint only what is new to them, failing where a page shows it.

The Lean module pages are rendered on a thread of their own (`native.start_lean_pages`) while
the process renders its other pages: the native renderer holds no interpreter lock except in its
calls back to Python (`native._Host`), and those and each Python page take `native.HOST_LOCK`,
since the Markdown converter and the memos are not made for two threads. A serial build
(`jobs=1`) freezes the model for the collector while it renders (`gc.freeze`), as the forked
workers of a parallel build do, and hands each page it renders to `_query.PageSink`, a thread of
the extension that writes and scans it without the interpreter lock while the next is rendered
(flag `build.PAGE_SINK`; a page the scanner leaves to Python is scanned at the end).

Pure `Site` helpers that the pages call hundreds of thousands of times (`name`, `plain`,
plain `link`s, `value_html`, fixed-subject `predicate`s, `filter_text`, the `reason` of a step
about the space itself, and the reason of each derived value by its cell) are remembered per
rendering process (`_memo`). A helper may be given
`@_memo` only if its result depends on nothing but its arguments and the finished model.

A content of `VALIDATE_ASIDE_MIN_SPACES` spaces or more is validated in a forked process while
the model is computed (`_validate_aside`); a failure of either reports the validation problems
first, as before. `build_site` tells the model so (`Site(..., validated=True)`): the model then
leaves to the validation what that checks of the same content, namely the certificate of each
sparse study (`sparse_studies.proof_problems`: freshness, selections and the SAT projection of
the candidates), which was otherwise run twice. A `Site` made without it checks them itself.

**Forked parts of the model.** In the same builds (`Site(..., aside=True)`) the model computes its
independent parts in forked processes (`_aside`: fork, pickle the result back; a part whose
process fails is computed in the parent, which then fails with its error): every study's
combinations and views (`_studies_aside`; `_STUDY_STATE` lists what it sets) and the rows under
each axiom (`content.derived_case_table`, `CASE_PROCESSES` processes, adopted
with `adopt_derived_cases`), while the parent loads the open-problems catalogue with its
bounties and the Lean library (the `meanwhile` of `_compute`: work the other processes do not
read, nor what the parent does before it starts them; a build in one process does it first)
and then computes the cardinal tables, whose pickle cost more to move than they cost to
compute. The links of the content's bodies, which the citations are made from, are read at
once by `_query.content_links` (`tbe_kernels::mdlinks`, on `LINK_THREADS` scoped threads:
0.15 s of CPU for the 24,600 bodies, where `Renderer.content_links`, its reference, took
0.53 s) when the citations are made, and in a process of their own (`_links_aside`) only
without it (`Site._native_links_root`). A `jobs == 1` build writes its data files
in a fork during rendering (`_data_aside`). The rows in ZFC of every space are derived
before any of these processes starts (`build_site`, before it forks the validation; `_compute`
for a `Site` made otherwise, together and on the kernel's threads: `content.prefetch_space_rows`): validation, the studies, the cardinal tables and the cases all read
them, and each process derived them again when the parent derived them meanwhile (four copies of
about a second each). A part may be moved to a process only if nothing computed before it joins
reads what it sets; what several parts read is computed before the first is started. A build given `jobs=1`
computes everything in order in one process. Processes are forked when no other thread runs
(`parallel.start_method`), or, with `TBX_SITE_FORK=1`, whatever threads run: a part of the model
lives a few seconds and writes only to its pipe, a rendering worker renders its pages one by one
without the extension's thread pool, and all are forked before the parent starts its own
rendering threads. One that got stuck all the same is killed: a part of the model after
`ASIDE_TIMEOUT` (the parent computes it), the rendering workers after
`parallel.FORCED_FORK_TIMEOUT` (the build fails). The test suite sets it in its pytest-xdist
workers, which always have other threads, with `TBX_SITE_JOBS=2` (`tests/conftest.py` gives the
measurements).

**The garbage collector.** Loading, validating and the model run without the cyclic collector
(`content.no_collection`, which `load_content`, `validate_content` and `all_facts` hold
themselves: every collection walks the millions of records and rows made so far, a fifth to a
third of the time). A build in one process then freezes the model (`gc.freeze`), renders with the
collector's first threshold at `RENDER_GC_THRESHOLD`, and writes the data files and resolves the
links without it.

**Hot loops outside the templates.** The loops that make most of a large page are `Site` methods
returning the finished HTML, not template loops; in `site/views.py` the `Pieces` of a view
(`_theorem_groups`: the theorems of a property's page; `_example_pieces`; the rows of the
cardinal functions); and, for everything with an item for each cell (a space's table, facts and
proof sections, a property's column, the values a theorem gives), the native cell table above,
whose reference the builders of `views.py` are. Likewise what every page of
a kind would compute again is computed once (`catalogue_boards`, `theorems_by_operator`). Their markup is part of the page: change it there, and keep the output of a cold build
the same unless the change is meant.

**The check.** Each page is scanned as it is written (`check.scan_text`: the Rust scanner, with
`html.parser` as the reference and the fallback), and its links are kept packed in one string
(`check.Links`: the real site has seven million). `check_output` then resolves them in Rust
(`_query.check_links_threads`, on up to eight scoped threads over chunks of pages, each with
its own caches; the few links it does not judge itself, those with a scheme, a query, a `%` or
an absolute path, or to an HTML file that is not a page, are asked of Python afterwards in
order; the Python loop of `_check_site` is its reference and still words every
problem it reports; 1.55 s → 0.7 s on the real site). The native renderer hands the ids of a
page over packed too (`check.Ids`, one string with NULs between; a set to whatever asks), which
the threads read where they are. `tests/test_site_scan.py` and `tests/test_native_site.py`
compare each with its reference on random inputs. The scanner counts lines only where a problem
or a link needs one, skips text nothing reads, and reads the token spans of highlighted Lean
(`<span class="lk">…</span>`) on a fast path: 6.6 s → 3.2 s of scanning over the real site.

*What the native renderer wrote is not parsed back where it noted what a scan would find.* A
page is rendered into a buffer of its thread (`engine::render_page`), and two kinds of value
note, as they are printed straight into it, a stretch the scan may pass over
(`htmlscan::Region`, `scan_with`): a block of highlighted Lean (`engine::Code`: the highlighter
records each link as it writes it, and inside `<pre>`/`<code>` a scan finds nothing else), and
the items of a list of examples (`examples::Table`: each item is scanned once, alone, when the
builder supplies it, and `htmlscan::vouch` answers for those that are balanced markup with
links only and no `{`, `%` or character reference that could begin a template expression; the
others are read as before). The scanner takes a stretch only where reading it could not differ
(inside code for the first; for the second, between tags with no expression half open, and
never with `scan_resources`), so the scan is the scan of the whole page: `native.CHECK_SCANS`
(`TBX_SITE_CHECK_SCANS=1`) makes every native page be scanned both ways and fails the build
where they differ (`tests/test_native_site.py` builds its fixtures so; the real site passes).
MathJax's head is inserted in place, moving the stretches with it. Lean module pages
12.3 → about 8.4 s CPU (highlighting 5.3 → about 1.9 s), view pages' rendering 8.4 → 7.6 s.

**The model's CPU time** (measured 2026-12-20, real content, `time.process_time` of the parent
plus `RUSAGE_CHILDREN`; the machine was shared, so read them to half a second): a build in one
process, validation and model, 12.7 s (15.3 s before the changes of that day); a build with
processes aside 15.9 s over the parent (5.4 s) and its seven children (26 s before, of which the
rows in ZFC derived five times, 646 groundings of the theory and the sparse certificates checked
twice were about 9 s). What is left is mostly the rows of the studies' examples (about 7,000
expression rows, 0.35 ms each in the kernel: 0.25 ms of propagation over some 100,000 literal
occurrences, twice, and 0.1 ms making the row's 270 derivations), then the grid and facts, the
citations, the Lean library (a second, most of it unpickling the parsed modules and hashing the
sources) and the open-problems catalogue (7,000 solution files). Profile with `cProfile` around
`Site(...)` with `aside=False`; with `aside=True` wrap `build._aside` to profile each child (a
profiler active in the parent makes the children fail).

**Where the time goes.** `TBX_SITE_TIMING=1` prints the seconds each phase of a build takes
(load, model, render, write, check). On four cores a cold build of the real site takes about a
minute (measured 2026-12-19: load 5 s, model 21 s, render 31 s, check 2 s); making the views of
the space, theorem and property pages (the model's last work) is most of what remains of rendering.

**Memory.** Building the `Site` for the real content takes about 3.1 GB, a whole build peaks at about
6 GB over all its processes, and so do the tests of the published site (`tests/test_site_data.py`; all
measured 2026-12-29, as proportional set size: each shared page counted once). A forked process shares the
model until it, or the parent, reads it: reading a Python object counts a reference, which copies its
memory page. So a process that reads much of the model costs 1 to 2 GB while it lives, and a spawned
one holds a whole copy. What keeps it there:

- *A forked process ends as soon as its work is done.* It leaves its result in a temporary file, not in
  a pipe where it would wait, with all its memory, for the parent to read (`build._aside`,
  `parallel.render_pages`). The grid's data is written by a process of its own (`Site.write_data`
  with `apart`), and each check of the published site's tests runs in a fresh one (`tests/forked.py`,
  `run_pool` with `fresh`).
- *Freed memory goes back to the system.* `parallel.return_freed_memory` after the model, after each
  native page group and after rendering: what the native threads free otherwise stays with the process.
- *Native page groups are prepared one ahead*, not all at once, while other processes render the rest
  (`native.start_native_pages`).
- *Examples keep what pages show.* The native table holds the first `THEOREM_LIMIT` examples of a study
  that use a theorem, and their number; an example's own theorems are numbers of a shared list of
  names (`build.TheoremIds`).
- *Derived-value caches are shared between the content views.* `full`, `pub` and `c` are filters
  of one content; where the same rows follow from two of them, the later one takes the earlier
  one's caches with `Content.share_derived_caches` (rows, grounded clauses and their pool), so
  nothing is derived or stored twice. Do not hand caches between views any other way.
- *Rows of expressions are not kept.* `Content._rows` is a `RowCache`: rows of spaces stay, rows
  of expressions (one per example of every study) are trimmed after each study is computed and
  capped at `EXPRESSION_ROWS_KEPT` afterwards. Rendering derives again the few it shows.
- *Grounded clauses are shared.* The Rust propagation kernel grounds the theory once for each
  kind of subject (an operator with the roles of its arguments: a few dozen `_query.Grounding`s,
  a few megabytes each in Rust's memory, at most `content._GROUNDINGS_KEPT`), and what the
  axioms, the side conditions and the subject change is a short list of the conditional clauses
  that apply (`_query.Present`); see "Rust kernels" in `docs/agents/tools.md`. The reference
  implementation's entries of `Content._combine_cache` differ in a few clauses only, so they
  share their clauses through the reference clause sets.
- *Lean sources are read again, not held.* A module read from a file keeps its path and SHA-256,
  not its bytes; the download of a certificate module is copied from the file, which must still
  have that digest (`Module.raw_bytes`). After the site is computed each ordinary module releases
  the text of its proofs (`Module.release_proofs`), and its own page reads them back while it
  renders (`Module.proofs`, entered by `Site.render_html`). Bodies of definitions stay in memory:
  other pages show them.


**The site lists only what has been proved in Lean; unformalised content never appears in a publishing
build.** A slice marked `in_progress` is left out of publishing builds entirely (its properties that no
published slice lists are demoted to secondary there, so they are not grid columns), and `--strict` means
"every *published* slice is verified on its own properties" (open rows that a recorded open problem
explains are allowed and shown as open). Open problems (`problems/`) are not Lean
results and appear in every build, on an "Open problems" list (grouped: from the literature, then questions of
our own) and a page each, which lists the grid cells it asks; axioms have their own list and
pages (statement, "See it in Lean", consistency references, what uses them). `uv run python -m topology_by_example.site build [--out DIR] [--source-base-url URL] [--slice ID]
[--strict] [--drafts]` generates a static site (default `_site/`, gitignored) from `content/` and prints
what it excluded and why (`site/publish.py`): theorems and directly proved values not `lean`; spaces without a formal carrier or built from unlisted spaces; body links to excluded items
(shown as plain text). A study is never shown as a table of all 2^n rows: its page (under `studies/`) lists its **minimal impossible combinations** (one per basis clause, as
the partial combination it forbids, with its theorem or, for a chain, its theorems in order; `slices.ImpossibleCombination`,
supplied through the hook `Site.impossible_entries`), the **combinations that occur** (basic examples
first, then their disjoint sums, or their products in a study whose `combine` is `product`; filterable), and, in sections of their own, combinations that are *open* (linked to an
open problem whose `combinations` contain them, with what is known under extra axioms) or independent. The "decide a
combination" control embeds the package's answer for every combination up to `DECIDE_LOOKUP_MAX` (8) properties and
otherwise computes it in the browser (`site.js` `decideCombination`, tested with Node against `decide` on every
combination of every real study; `build --decide-lookup-max -1` forces that mode). A combination counts as occurring or
impossible only if its relevant property values/theorems are Lean-verified; otherwise it is *expected* (the content records an answer
not yet in Lean; nothing unformalised is linked) or *open* (no answer). `--strict` (for publishing a finished slice) fails if any classification or required
study coordinate is unverified, except researched open questions. Unrelated missing
properties never block publication. Spaces with formal carriers may have partial profiles;
missing values display as currently unknown and need no placeholder or problem. Only cells
linked to a researched problem are called open questions. Unverified claims are removed
before deriving published values; prose must describe only the verified facts it links. `--drafts` (local review only, never published) includes unformalised material,
labelled "not yet formalised", with a banner on every page. `... serve [--build] [--port N]` previews on
127.0.0.1 (serving the checkout). **Families** have one page each (`families/<id>.html`: definition and
description, the family's results `r-<id>`, the members' rows side by side with the differing properties marked,
the family's values `v-<id>` with proofs, under two subheadings ("For every space of the family", "Under
conditions"), each headed by what it states (a value that restates its only condition,
whose family condition names that `property`, is headed by the property alone and introduced as the condition;
legends say values are proved once for the family), then a section per member `m-<member>`
leading with its condition, its `example` and how it differs from the other members, then everything a space page
has, every id prefixed `m-<member>-`), with an "On this page" list of these sections and the members. A family with one member says so and shows
its one row, with no comparison between members. A member is named by what its row covers ("Indiscrete space with at least
two points"), its familiar example's name an alias; members have no page, and every link to a member (or its values and results) goes to its section
(`Site.href`, `Site.anchor`). The grid's rows and the spaces index are in the groups of `space-groups.yaml` (a heading row per group that
folds it, a section per group), the grid has a heading row per family above its members (a rule beneath the last member, `tr.family-end`,
closes the block), the spaces list gives the family once with its members beneath (in a ruled block), and
search finds both. A **construction's page** lists its transfer theorems grouped as the properties index
groups the properties, each under the property it says of the constructed space
(`Site.theorems_by_property_group`; secondary properties under "Properties used in proofs"). Pages list a space's main values and, in a **Facts** section, its positive facts
and its directly proved negative ones (negative facts that merely follow from theorems are shown only where a derivation
cites them), then, in a **Results** section, its results (each with an anchor `r-<id>`, statement, proof and "See it
in Lean"; only `lean` ones in a publishing build), before the table of properties and the proofs. **Backlinks**
(`Site.citations`, computed from the body links of the prose a build shows, so never from excluded material): a theorem's
"Where it is used" section lists the places whose prose cites it (space pages, at the cited proof's or result's anchor;
other theorems; anything else), after the uses its derivations make of it and without repeating them, and is omitted
for a general theorem nothing cites; a result cited elsewhere gets a "Used in" line; constructions and axioms list
their citations too. A **References** section at the bottom of each page is exactly `record_references` (a value's own
references sit with its proof). The Lean library `lean/TopologyByExample/**` (except the holding directory `Wip/`) is presented as reading pages under
`lean/` (one per module: docstrings as prose, each declaration with an anchor, its statement highlighted at build time
with Pygments and its proof collapsed). Links to original evidence point to its declaration or
the record's own proof expression on the HTML term pages. A built space's construction line,
the spaces list and a study's sums and products
say the construction in words: the operator's `phrase` (`"the product of {arg1} and {arg2}"`; default "the <name> of
..."; a product of a space with itself is "the square of X", `build.SQUARE_OPERATORS`), the words before "of" linking to the operator, each argument by its subject form, or, for a member, by its
`example_name` linked to the member's section (in a formula, without its article: "Discrete space $\mathbb{N}$ ×
..."). The build fails if a declaration the content names is missing. Reader-facing pages
other than About, Errata and the Lean pages carry no Lean identifiers (tested).

**Navigation.** Every page has a slim header (the site's name; on narrow screens a Menu button) and a **sidebar**,
`<nav id="site-nav" aria-label="Site">`, in groups (`build.NAV_GROUPS`): a "find a page" box (searches names and
aliases in `static/search-index.js`, written at build time and loaded on first use, as a script so that it works from
`file://`), Home, *Catalogue* (Glossary, Spaces, Properties, Cardinal functions, Theorems, Constructions), *Explore* (the grid,
Implications, Find an example), *Research* (Monographs, Open problems, Axioms beyond ZFC, the Lean library)
and *About* (About, Bibliography, Errata). The **Glossary** (`glossary/index.html`, built by `site/glossary.py` with
client payload `static/glossary-index.js` as `window.TBX_GLOSSARY`) unifies standalone concepts (`content/glossary/<id>.md`,
each with its own page `glossary/<id>.html`, topic pills, and "Where it is used" backlinks) together with all published
properties, named spaces, families, constructions, cardinal functions, and axioms, providing client-side faceted search
(text search with exact/prefix ranking, multi-select kind and topic chips with disjunctive live counts, alphabetical
letter bar, sort toggle, and URL-hash state; tested in Node via `site/jscheck.py`) and a complete no-script alphabetical
fallback. The current section and page carry `aria-current`. Only the current
section shows its child links. The sidebar is sticky on wide screens and folds behind the Menu button below 56rem.
**It works without JavaScript**: an inline script in each page's head adds the class `js` to `<html>` before the page
is drawn, so script-only controls (`.js-only`: the Menu button, filter boxes, the decide control and the combination
filters) are laid out from the start and hidden without a script, while the no-script fallbacks (`.no-js-only`: a
Menu link to `#site-nav`, which shows itself as the link's `:target`) are hidden with one; nothing shifts on load.
`check.check_site` requires on every page a skip link to `#main` first, the site menu and exactly one
`<main id="main">`. The generator writes studies under `monographs/` and operators under `constructions/`.
**The front page** uses the introduction and curated links in `content/home.md`. With monographs available
it picks up to four starting points in editorial order, one per destination type outside the monographs.
Published volumes and companion works follow. The monographs index also lists drafts. The theorems index
has the full set of highlights. **Long articles** get an on-page menu from their section headings
(`initContents`), sticky on the right at 80rem and collapsible below. Space proofs use native disclosures.
`openTarget` opens a proof when following its existing fragment link.
**Leading on:**
a breadcrumb above each record's title; on a space page, "Spaces most like this one" (`Site.similar_spaces`: at most
`SIMILAR_MAX`, differing in at most `SIMILAR_MAX_DIFF` main properties, with the differences in words); on a property
page, examples of spaces with and without it (`property_examples`, those proved directly first) before the full
table, and its theorems grouped by kind; previous/next between studies. **Listings** (spaces: by the groups of `space-groups.yaml`, else
defined directly, then built; properties: by study, then those used in proofs; theorems: implications, per construction, general) have a
filter box (`.list-filter`, items `data-filter`, groups `data-filter-group`) that shows everything without a script.
A group longer than `LIST_SECTIONS_MIN` (40) falls into sections: the spaces alphabetically by plain name (with a line
of letters to jump to; a family is one entry, under its own name, with its members beneath:
`Site.space_list_entries`, `Site.alpha_sections_entries`), the implications by the property their conclusion is
about (`Site.alpha_sections`, `Site.implications_by_conclusion`).

**Find an example** (`find.html`) shares `static/grid-data.js` with the grid. The fragment encodes positive
and negative requirements by property ID. `findExamples` matches verified values and reports additional
assumptions separately. Independent cells must all match in one recorded case with identical assumptions.
The finder does not combine additional case assumptions with a conditional construction. If there is no match,
`finderConflict` traces unit propagation through verified ZFC clauses to a contradiction, linking each step.
Possible matches have at least one verified match and one unknown. They are sorted by the number of unknowns
after propagating the query together with each candidate's known facts to discard contradictions.
This is incomplete. An unsuccessful search says nothing about whether the combination is possible or open.
Without JavaScript the page links to the grid and monographs.

**The grid page** (`templates/grid.html`, pre-rendered default body by `Site.grid_default_body`, full client data written
to `static/grid-data.js` as `window.TBX_GRID` by `Site.grid_client_data`, including compact unconditional implication
clauses in `theorems`) is a dynamic combination explorer across every
published space and every property (both main and supporting). By default it checks a curated starter set of six core
properties (`GRID_DEFAULT_CHECKED`: `t2`, `regular`, `normal`, `compact`, `connected`, `metrizable`, falling back to
`property_order[:6]` on synthetic fixtures) alongside six unchecked starter properties (`GRID_STARTER_EXTRA`), study
presets (`Site.grid_presets`, pinning each study's `ambient` properties to true), a searchable "Add property" picker
covering all properties, and a compact "Suggested" bar (`suggestGridProperties`, up to 5 properties not already in the
list and not implied by the pinned properties, ranked by theorem connections and combination-splitting power). Each
property can be checked as a column, unchecked, pinned to true (`✓`) or false (`✗`), or dragged (by either its chip label
or its table column header; `reorderGridItems`, also persisted in the URL hash) to reorder columns; pinned properties
filter the spaces strictly and are never shown as columns, and columns wholly determined by the pinned properties under
ZFC implication theorems (`computeDeterminedByPins`: unit propagation plus failed-literal probing) are greyed out. For
each realized combination of the
selected columns, `computeGridView` in `site.js` (pure, tested in Node via `site/jscheck.py` with parity against
`Site.grid_default_view`) picks the highest-ranked "coolest" representative space (`Site.space_coolness_scores`: ZFC
over conditional, featured, Steen & Seebach / π-Base, curated space groups, base constructions, results, citations,
prose richness, and non-triviality) and exposes the other matching spaces via an expandable "+N more" sub-row (plus an
"All matching spaces" mode, sort selector, space-name filter, optional "Include unknown (?)" toggle, and URL-hash
state). Without JavaScript, `grid.html` displays the pre-rendered default representative table cleanly. Cells link to
the space's `#p-<property>` (or `#m-<id>-p-<property>` for family members) when anchored, and to the space page itself
for unanchored secondary properties.

**The properties by strength.** A study's minimal impossible combinations of the form "A but not B" are the
implications between single properties: the study page draws them, right after the introduction, as a diagram
(`site/hierarchy.py` picks them; `site/dag.py` lays them out at build time, Sugiyama-style, and emits inline SVG: no
script, no external library, colours from the CSS variables). It draws the transitive reduction (an implication that
follows from others is named beneath as "also proved directly"); a chain of theorems is a dashed arrow; boxes link to
property pages, arrows to theorem pages (a chain to its list entry); labels are plain text (`Site.plain`), since
MathJax cannot typeset SVG text. Rows or columns are chosen per diagram (`direction="auto"`); a diagram keeps at least
three quarters of its size and scrolls sideways in its own box on a phone. A collapsed `<details>` beneath lists the same
implications with their "See it in Lean" links and carries their `#x-<study>-<key>` anchors (`site.js` opens it when a
link lands inside). The other minimal impossible combinations (several hypotheses) are listed as results right after it, each
stated as its theorem (or chain) with the combination it rules out as the consequence; then come the decide
control, the combinations that occur, the open and independent ones and the results beyond ZFC. Copy that
names how examples are combined (the summary, the occurring lists' headings, the About page) is computed from
each study's `combine` and the operator's record (`Site.combine_words`, `Site.combine_groups`). The grid
groups its columns by study (`Site.property_groups`, a list of (`ColumnGroup`, properties)): a study whose properties all belong to another study
has no group, and each property joins the first remaining study (in `study_order`) that lists it; the main
properties no study lists follow in the named groups of `content/property-groups.yaml` ("Further compactness
properties"), then under "Other properties". The properties index uses the same groups. The implications page
(`implications/index.html`) draws overlapping topics from `site/implication_topics.py`. These selections
only control presentation. `hierarchy.property_overview` contracts equivalent properties and reduces all
Lean-verified unconditional single-property implications in ZFC together before selecting arrows for
each topic. Proofs across topics are listed separately under each diagram. A new property with arrows
but no diagram gets a neighbourhood diagram automatically. The legacy `diagram` field is ignored.
The topic filter searches property names and aliases. Hover or focus a property to trace its arrows.

Generator: `src/topology_by_example/site/` (`build.py` views and pages, `publish.py` the Lean-only rule,
`render.py` Markdown with TeX emitted as `\(...\)`/`\[...\]` in `.math` elements for MathJax, linted at build
time; open-problem catalogue text, which has no TeX delimiters but informal notation (`X_i`, `2^{aleph_0}`, `<=`,
backticks), goes through `render.notation_html`/`notation_text` (Jinja filters `notation`, `notation_text`), which
render it server-side as `<sub>`/`<sup>` and Unicode symbols; `lean_pages.py` the textual Lean parser and highlighter, `check.py` HTML/link/anchor checker); Jinja2 templates in
`site/templates/`, hand-written CSS/JS in `site/static/`. MathJax 4.1.3 and its font are vendored in
`site/static/vendor/` (see LICENSING.md; never edit them) and loaded, on pages with mathematics, from the
site itself: **a page loads nothing from another host** (`check.external_resources`, tested) and works
offline and from `file://`. `SiteConfig.mathjax` (`MATHJAX_VENDORED` by default; `MATHJAX_CDN`, pinned with
SRI, via `build --mathjax-cdn`) chooses where it comes from. **Pages are generated only from `content/` and the package's computed views** (rows and
derivations, `grid`, `decide`/`check_slice`, source comparisons and pinned notes, which appear only on the
errata page): never write a fact about a space, property or theorem into a template. The build fails on
invalid content, a body link that does not resolve, broken math, an undefined template variable, malformed
HTML or a broken internal link/anchor. Tests: `tests/test_site.py` (fixture), `tests/test_site_data.py`
(real site).
