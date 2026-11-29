# Writing the prose of `content/`

This guide is for whoever writes or rewrites the Markdown bodies under `content/`. Follow it
exactly. The bodies are mathematical exposition for a reader; everything else about a record
(its values, statuses, ids, cross-ids, Lean declarations and bibliography) is structured data in
the front matter, and the site displays it separately.

## What you may change

Only the body: the text after the closing `---` of the front matter. **Never touch the front
matter**: not `name`, `aliases`, `value`, `status`, `lean`, `lean_proof`, `cross_ids`,
`construction`, `sources`, `references` or anything else. Do not add, remove or rename files.
Do not change what a theorem states or what value a file records; if the prose seems to
disagree with the front matter, leave both alone and report it.

## Audience and voice

- The reader is a graduate student or working mathematician who knows general topology at the
  level of a first course (open sets, bases, subspaces, products, compactness, metric spaces).
  Do not explain those; do define anything beyond them, or link to the page that does.
- British spelling (neighbourhood, realise, metrizable is the standard exception).
- Plain declarative sentences. One idea per sentence. No rhetorical questions, no
  exclamations, no "Note that", "Clearly", "It is easy to see", "Recall that".
- No first-person plural for the project ("we use", "we prefer", "our definition"). "We" is
  allowed only in the mathematical sense inside a proof ("we show that $V$ is open").
- As long as the mathematics needs and no longer. No padding, no summary of what was just said,
  no announcements of what comes next beyond a short "We show that …".

## Forbidden material

The lint (`uv run python -m topology_by_example.content check`) rejects these (and the
disclaimers described under "Property" below). Each has a reason:

1. **Project-internal framing.** Slice ids (`S1`) and the word "slice"; "base space", "top
   space"; rows written as bit-strings (`101101`); "the algorithm"; "asserted" and "derived"
   in the pipeline sense ("(both derived)", "the only value asserted here"); transfer
   theorems, crosswalks, the tools. *Reason:* the reader is reading about a space or a
   theorem, not about how this project stores and checks it. The site shows which theorem
   gives each value, and which examples a space serves, from the data.
2. **Inline citation.** "The book", "the book's Example 48", "Steen and Seebach", "Engelking's
   *General Topology*", "π-Base", π-Base ids, "Example N", page numbers. *Reason:* every page
   has a References section at the bottom, generated from the record's `references` (and its
   cross-ids). Citations belong there, in structured form. Only the **second edition** of
   *Counterexamples in Topology* is cited. Names of spaces and theorems that happen to be
   people's names (Sorgenfrey line, Arens–Fort space, Smirnov's deleted sequence topology,
   Lindelöf) are not citations and are fine.
3. **Lean and Mathlib.** The words Lean and Mathlib, declaration names
   (`TopologyByExample.LexicographicSquare`), code spans of any kind, "instance search", how
   Mathlib represents something, what Mathlib has or lacks, "the Lean proof takes a different
   route". *Reason:* each space, theorem and proof page links to a rendered presentation of
   its Lean proof. The prose is the informal mathematics. If a Lean proof uses a different
   mathematical idea worth knowing, state the idea as mathematics ("Alternatively: …"),
   without mentioning Lean.

A terminology note may need to say that other authors use a word differently. Say so as
terminology ("Some authors include regularity in the definition"), and put the citation in
`references` (ask for it to be added if it is missing; do not add it yourself). In the rare
case where the prose genuinely must name an author or source, the exemption mechanism is
`content/lint-exemptions.yaml`: entries `{file, rule, match, reason}`, each silencing one rule's
matches of `match` in one file. Every exemption needs a reason, and unused ones are errors.
Exemptions are for the project owner to approve, not for the rewrite to add.

## Structure of each kind of page

**Space (`spaces/<id>/index.md`).**

1. `## Definition`: a self-contained definition: the underlying set, then the topology, by a
   base, neighbourhoods, an order or a construction, whichever is natural. Fix notation here
   ($I = [0, 1]$, $p = (0, 0)$, $C_m$ for the $m$-th column, …) and reuse it on the value
   pages. If the definition is not obviously a topology, prove it in a sentence or two.
2. `## Description`: a short orientation paragraph saying what the space is like and why it is
   interesting *mathematically*: what it distinguishes, in words. For example: "It is compact
   and first countable but not separable, so first countability and compactness together do
   not give separability." A Description may point out what the space shows only through
   statements established on the site: the space's own values and facts, and theorems, each
   linked. It introduces no new claim that is not proved somewhere on the site.

**Value (`spaces/<id>/<property>.md`).** `## Proof` (or no heading for a one-line proof). State
what is to be shown if it is not obvious from the page title, then prove it, complete and
checkable, using the notation of the space's definition. End with $\blacksquare$. Cite other
results on the site by link, by name ("by the theorem that [separable metrizable spaces are
second countable](…)"), never by id. Consequences for other properties may follow the proof,
briefly, with a link to the theorem that gives each.

A long proof is broken up so that its structure is visible: state at the start what will be
shown ("We show that $s \in S$ and that $s = M$"), then give each part as an italic lead-in
(*Claim 1: $s \in S$.*, *Case $t = 0$.*) or as a list of cases, and finish by saying how the
parts combine. A case left to symmetry names the symmetry once (an order-reversing bijection, a
homeomorphism swapping two points) so that the reader can carry it out. This applies to every
kind of page.

**Fact (a value of a secondary property, e.g. `spaces/<id>/compact.md`).** Written exactly like a
value page: the proof of the specific fact about this space, then, in a sentence, the values of
the main properties it gives, briefly, and the theorems (by link) that give them. A space page shows its
facts (positive ones first) in a Facts section next to its values; the site generates that
section from the data, so the index page does not list them.

**Factoring.** A proof about a space is a specific fact about that space plus general theorems.
Never inline a general argument in a value page: if the proof is "this space has $Q$, and every
space with $Q$ has $P$", the value page proves $Q$ (a fact) and the theorem "$Q$ implies $P$" has
its own page; the value $P$ then needs no page of its own. Keep a direct proof only when the
argument is genuinely about this space.

Creating a theorem page needs a verified statement and front matter, so it is not part of a prose
rewrite. When a value or fact page you are rewriting contains a general argument (a criterion
for all linearly ordered spaces, say), keep it, as a clearly marked aside after
$\blacksquare$ ("Alternatively, …", "More generally, …"), complete as before, and report it as a
candidate theorem. Do not delete it and do not fold it into the main proof.

> *Before* (lexicographic square, Lindelöf): a page proving that every subset of the square has a
> least upper bound, then that a complete linear order is compact in its order topology, then
> that compact spaces are Lindelöf.
>
> *After:* the fact page "completely linearly orderable" proves only that the lexicographic order
> on $I^2$ is complete; the theorems [completely linearly orderable spaces are compact](…) and
> [compact spaces are Lindelöf](…) have their own pages, and Lindelöf follows from them.

**Theorem (`theorems/<id>.md`).** `## Statement`: the theorem in one sentence. `## Proof`: the
proof, ending with $\blacksquare$. Optional remarks afterwards (a stronger form, an alternative
argument), each a sentence or two.

**Property (`properties/<id>.md`).** `## Definition`: the definition, then standard equivalent
formulations if any. Introduce each as an equivalent formulation ("Equivalently, …") and give
its reason in a line or two; where a theorem page proves the equivalence, link it instead. Do
not state an equivalent formulation as part of the definition, and do not state one with
neither a reason nor a link. Drop a formulation that merely restates the definition in other
words; a property page need not list every equivalent form. An auxiliary notion that the
definition needs (a complete linear order, the finite intersection property) is defined inside
the Definition section, before the sentence that uses it. `## Conventions` (only if needed): other
names for the property and other authors' variants of the definition, stated as terminology.

A definition states what the property *is*, and stops. Do not attach disclaimers about what is
not assumed, not required, not included or not meant ("No separation axiom is included", "we do
not require Hausdorff", "$X$ need not be T₁", "unlike some authors, …"). Where other authors build
an extra assumption into the same word, say so in a short terminology note under
`## Conventions`, as a positive statement about their usage, with the citation in `references`.
The lint (`style-disclaimer`) flags the common forms in a property's definition section.
Conditions that are part of the definition are not disclaimers: "if … then …" clauses, cases
and remarks such as "in particular a complete linear order has a least element" are
fine. The ban is only on statements about what the definition does *not* assume. An "in
particular" remark about a degenerate case (the empty space, a one-point space) is allowed only
when it is a true consequence worth stating ("in particular the empty space is separable"),
never as a disclaimer; check every definition and equivalent formulation against these cases.

> *Before:* "A space $X$ is **Lindelöf** if every open cover of $X$ has a countable subcover. No
> separation axiom is included."
>
> *After:* "A space $X$ is **Lindelöf** if every open cover of $X$ has a countable subcover." and,
> under Conventions, "Some authors additionally require a Lindelöf space to be regular."

**Operator (`operators/<id>.md`).** `## Definition`: the construction and its topology.
`## Notes`: basic facts a reader needs (e.g. which properties it preserves), each linking the
theorem page that proves it where there is one.

**Axiom (`axioms/<id>.md`).** `## Statement`: the axiom, named in bold in the sentence that
states it ("The **continuum hypothesis** states that …"), then equivalent forms, each with a
reason, as for a property.

**Collection of properties (`slices/<id>.md`).** The properties, the implications between them
(in words), and the examples that separate them, each with a link and the properties it has
and lacks.

## Links

Link to other pages with relative Markdown links to the content file, as the bodies already
do. The link text is the thing's name or statement, never its id:

| from | to | link |
|---|---|---|
| `spaces/a/index.md` | space `b` | `[Sorgenfrey plane](../b/index.md)` |
| `spaces/a/<p>.md` | theorem `t` | `[separable metrizable spaces are second countable](../../theorems/t.md)` |
| `spaces/a/<p>.md` | property `q` | `[Lindelöf](../../properties/q.md)` |
| `theorems/t.md` | theorem `u` | `[…](u.md)` |
| `properties/p.md` | property `q` | `[separable](q.md)` |
| `slices/s.md` | space `b` | `[one-point space](../spaces/b/index.md)` |

The site resolves these links; a link to a file that does not exist fails the build.

## Mathematical typesetting

- Inline maths `$…$`, display maths `$$…$$` on lines of their own. Mathematics always goes in
  maths mode, including single letters ($X$, $p$) and numbers in formulas.
- Use standard LaTeX that the site's renderer (MathJax) supports: `\mathbb`, `\mathcal`,
  `\mathfrak`, `\setminus`, `\subseteq`, `\cap`, `\cup`, `\bigcup`, `\emptyset`, `\overline`,
  `\le`, `\ne`, `\varepsilon`, `\dots`, `\sqcup`, `\times`. No macros of our own.
- Fixed notation: $\mathbb{N} = \{0, 1, 2, \dots\}$, $\mathbb{Q}$, $\mathbb{R}$;
  $I = [0, 1]$; intervals $(a, b)$, $[a, b)$, $[a, b]$; balls $B(x, r)$; closure
  $\overline{A}$; disjoint sum $X \sqcup Y$; product $X \times Y$; the continuum
  $\mathfrak{c}$. In an ordered space write the order as $<$, open intervals as $(p, q)$ and
  rays as $\{s : s < q\}$; for the lexicographic square define the order once,
  $(a, b) < (c, d)$ iff $a < c$, or $a = c$ and $b < d$, and do not write $\times_\ell$. Write
  the Sorgenfrey line as $\mathbb{S}$, introduced on its page.
- Use the property names as words in prose ("Hausdorff", "first countable"); T₂ only as an
  alternative name on the property page.
- End proofs with $\blacksquare$.

## Examples

**Before** (lexicographic square, Description):

> A compact, first countable Hausdorff space that is not separable: each vertical segment
> $\{x\} \times (0, 1)$ is open. It is the S1 base space for the row "first countable, Lindelöf,
> Hausdorff, but not separable". The book's Example 48 is this space.
>
> In Lean it is `TopologyByExample.LexicographicSquare`, Mathlib's lexicographic product
> `unitInterval ×ₗ unitInterval` with the order topology (`Preorder.topology`); Mathlib does not
> construct this example itself.

**After:**

> A compact, first countable Hausdorff space that is not separable: the vertical segments
> $\{x\} \times (0, 1)$, $x \in I$, are uncountably many pairwise disjoint nonempty open sets.
> So compactness and first countability together do not imply separability. Since
> [compact spaces are Lindelöf](…) and [Lindelöf metrizable spaces are separable](…), it is not
> metrizable, so a compact Hausdorff space need not be metrizable.

(Example 48 is in the record's references; the Lean link is the site's. Each consequence comes
from the space's values and a linked theorem; nothing new is claimed.)

**Before** (lexicographic square, after the compactness proof):

> The Lean proof shows the first step in general (a lexicographic product of complete linear
> orders is a complete linear order) and takes the second from Mathlib (a complete linear order
> is compact in its order topology).

**After:**

> Both steps are instances of general facts: a lexicographic product of complete linear orders
> is a complete linear order, and a complete linear order is compact in its order topology.

**Before** (a value page):

> Being Lindelöf and not separable, it is not metrizable (both derived).

**After:**

> Being Lindelöf and not separable, it is not metrizable, since
> [Lindelöf metrizable spaces are separable](../../theorems/lindelof-metrizable-implies-separable.md).

**Before** (Lindelöf, Conventions):

> - Mathlib's `LindelofSpace` is this notion, stated with filters (…).
> - Some authors do: Engelking's *General Topology*, for example, defines Lindelöf spaces to be
>   regular.

**After** (the Engelking reference is in `references`):

> Equivalently, every nontrivial filter that is closed under countable intersections has a
> cluster point. (…a line or two of reason…)
>
> ## Conventions
>
> - Some authors include regularity in the definition of a Lindelöf space.
