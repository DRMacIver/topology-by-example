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
  Do not explain those; define anything beyond them, or link to the page that does.
- British spelling (neighbourhood, realise; metrizable is the standard exception).
- Plain declarative sentences. One idea per sentence. No rhetorical questions, no
  exclamations, no "Note that", "Clearly", "It is easy to see", "Recall that".
- No first-person plural for the project ("we use", "our definition"). "We" is allowed only in
  the mathematical sense inside a proof ("we show that $V$ is open").
- As long as the mathematics needs and no longer. No padding, no summary of what was just said,
  no announcements of what comes next beyond a short "We show that …".

## Forbidden material

Never write these; the lint (`uv run python -m topology_by_example.content check`) rejects most
of them, and the disclaimers described under "Property" below:

1. **Project-internal framing.** Slice ids (`S1`) and the words "slice", "base space", "top
   space", "row" (say "combination of properties"); bit-strings (`101101`); "the algorithm"; "asserted" and "derived" in the
   pipeline sense ("(both derived)"); transfer theorems, crosswalks, the tools. *Reason:* the
   reader is reading about mathematics, not about how this project stores and checks it; the
   site shows which theorem gives each value from the data.
2. **Inline citation.** "The book", "Steen and Seebach", "Engelking's *General Topology*",
   "π-Base", π-Base ids, "Example N", page numbers. *Reason:* every page has a References
   section generated from the record's `references` and cross-ids. Names of spaces and theorems
   that are people's names (Sorgenfrey line, Arens–Fort space, Lindelöf) are not citations.
3. **Lean and Mathlib.** The words Lean and Mathlib, declaration names, code spans of any kind,
   how Mathlib represents something, "the Lean proof takes a different route". *Reason:* the
   site links each page to its Lean proof. If a Lean proof uses a different mathematical idea
   worth knowing, state the idea as mathematics in an aside (see "Asides and remarks").

A terminology note may say that other authors use a word differently: say so as terminology
("Some authors include regularity in the definition"), with the citation in `references` (ask for
it to be added if missing; do not add it yourself). Exemptions from the lint
(`content/lint-exemptions.yaml`, `{file, rule, match, reason}`) are for the project owner to
approve, never for a rewrite to add.

## Proofs

Every proof is complete and checkable, uses the notation fixed on the page it belongs to, and
ends with $\blacksquare$. A proof of one line needs no `## Proof` heading.

- **Structure.** A long proof states at the start what will be shown ("We show that $s \in S$
  and that $s = M$"), gives each part an italic lead-in naming what that part proves
  (*Claim 1: $s \in S$.*, *Case $t = 0$.*) or a list of cases, and says how the parts combine.
- **If and only if.** One italic lead-in per direction, each naming what the step proves
  (*If $X$ and $Y$ are Lindelöf.*, *A countable base of $X \sqcup Y$ gives one of $X$.*), with
  the direction "parts ⇒ whole" (summands or factors to the sum or product) first.
- **Symmetry.** A case left to symmetry names the symmetry (an order-reversing bijection, a
  homeomorphism swapping two points) so that the reader can carry it out. Use the fixed phrases
  "Exchanging the roles of $X$ and $Y$ gives the same for $Y$" and "exchange the roles of $x$ and
  $y$". When the other case takes only a sentence, write it out instead.
- **Two topologies on one set.** When a proof uses two topologies on the same set (a space and
  the Euclidean line, say), it says which one each set carries ("open in the Euclidean
  topology", "give $W$ the subspace topology of the Euclidean line").
- **Metrics.** A proof that defines a metric checks the metric axioms, the triangle inequality
  included, before using it.
- **Citations.** Cite other results on the site by link with their name or statement ("by the
  theorem that [separable metrizable spaces are second countable](…)"), never by id. Link a
  property page at the point where a proof uses that property's equivalent form.

## Asides and remarks

Text after $\blacksquare$ is held to the same standard as the proof: complete, every term
defined on the site or first-course material, every claim proved there or linked to a page that
proves it. Otherwise delete it.

- **Consequences** for other properties may follow a value proof briefly, each with a link to
  the theorem that gives it.
- **Alternatives** ("Alternatively, …") give another complete argument, short, using no notion
  the site does not define.
- **General arguments** belong on theorem pages (see "Factoring"), of whichever kind fits: an
  implication between properties, a statement about a construction, or a *general theorem* (a
  criterion, a lemma, a classical result such as Tychonoff's theorem). An aside is the exception.
  Creating a theorem page is not part of a prose rewrite: when a page you rewrite contains a
  general argument that has no page yet, keep it as a clearly marked aside ("More generally,
  …"), complete as before, and report it as a candidate theorem. Do not delete it and do not
  fold it into the main proof.

## Factoring

A proof about a space is a specific fact about that space plus general theorems. If the proof is
"this space has $Q$, and every space with $Q$ has $P$", the space's page proves $Q$ (a fact) and
the theorem "$Q$ implies $P$" has its own page; $P$ then needs no page of its own. A general
argument that is not an implication between properties (a criterion for first countability of
ordered spaces, a covering lemma) is a general theorem with its own page, which the proof cites
by link. Keep a direct proof only when the argument is genuinely about this space.

> *Before* (lexicographic square, Lindelöf): a page proving that every subset of the square has a
> least upper bound, then that a complete linear order is compact, then that compact spaces are
> Lindelöf.
>
> *After:* the fact page "completely linearly orderable" proves only that the lexicographic order
> on $I^2$ is complete; [completely linearly orderable spaces are compact](…) and
> [compact spaces are Lindelöf](…) have their own pages, and Lindelöf follows from them.

## Structure of each kind of page

**Space (`spaces/<id>/index.md`).**

1. `## Definition`: a self-contained definition: the underlying set, then the topology, by a
   base, neighbourhoods, an order or a construction, whichever is natural. Fix notation here
   ($I = [0, 1]$, $p = (0, 0)$, $C_m$ for the $m$-th column, …) and reuse it on the value
   pages. If the definition is not obviously a topology, prove it in a sentence or two. When
   the definition differs from a better-known characterisation, give that as an
   "Equivalently, …" paragraph with a proof.
2. `## Description`: a short paragraph saying what the space is like and what it shows
   mathematically ("It is compact and first countable but not separable, so first
   countability and compactness together do not give separability"). Name specific
   properties, each linked to the page that proves it (the space's value or fact page, or the
   theorem that gives it): never a vague paraphrase such as "has every countability property",
   and never a property that has no page on the site. It makes no claim not proved on the site.

**Value (`spaces/<id>/<property>.md`).** The proof (see "Proofs"), stating first what is to be
shown if the page title does not make it obvious.

**Fact (a value of a secondary property, e.g. `spaces/<id>/compact.md`).** Written exactly like a
value page, followed, in a sentence, by the values of other properties it gives, each with the
linking theorem. The site lists a space's facts in their own section, so the space's index page
does not.

**Theorem (`theorems/<id>.md`).** `## Statement`: the theorem in one sentence; link each property
in it that is not first-course material. State every side condition the front matter records
("If $X$ and $Y$ are nonempty, …"). `## Proof`. Remarks after the proof follow "Asides and
remarks".

**General theorem (`kind: general`).** The `## Statement` is the only statement the page has, so
it must say exactly what the Lean declaration named in the front matter proves: the same
hypotheses (including nonemptiness, countability of an index set, a topology being the order
topology), the same conclusion, and only the direction proved (if Lean proves "if", do not write
"if and only if"). Fix the notation there. If you are unsure what the declaration says, leave the
statement alone and report it. Cite a general theorem from other pages by link with its name or
statement, like any other theorem.

**Property (`properties/<id>.md`).** `## Definition`: the definition, then standard equivalent
formulations, each introduced by "Equivalently, …" with its reason in a line or two (or a link
to the theorem page that proves it). Never state an equivalent formulation as part of the
definition or without a reason; drop one that merely restates the definition. An auxiliary
notion the definition needs (a complete linear order, the finite intersection property) is
defined in the Definition section before its first use. `## Conventions` (only if needed):
other names and other authors' variants, stated as terminology.

A definition states what the property *is*, and stops. No disclaimers about what is not assumed,
required or included ("No separation axiom is included", "$X$ need not be T₁", "unlike some
authors, …"); where other authors build in an extra assumption, say so positively under
Conventions. Conditions and consequences that are part of the definition are fine ("in
particular a complete linear order has a least element"). Check every definition and equivalent
form against the degenerate cases (the empty space, a one-point space), and state such a case
only when it is a true consequence worth stating ("in particular the empty space is separable").

> *Before:* "A space $X$ is **Lindelöf** if every open cover of $X$ has a countable subcover. No
> separation axiom is included."
>
> *After:* the first sentence alone, and under Conventions, "Some authors additionally require a
> Lindelöf space to be regular."

**Operator (`operators/<id>.md`).** `## Definition`: the construction and its topology.
`## Notes`: basic facts a reader needs (which properties it preserves, say), each linking the
theorem page that proves it.

**Axiom (`axioms/<id>.md`).** `## Statement`: the axiom, named in bold in the sentence that
states it ("The **continuum hypothesis** states that …"), then equivalent forms, each with a
reason, as for a property. Consistency results are cited in `references`, never argued.

**Problem (`problems/<id>.md`).** `## Statement`: the question in one sentence, every term defined
or linked. `## What is known`: partial and conditional results, each with the axioms it assumes
(linked to their pages when the site has them, otherwise defined in a sentence), with no proofs
of results that are only cited. A section saying in reader terms which combinations of
properties the problem decides. No inline citations: the literature is in `references`.

**Collection of properties (`slices/<id>.md`).** An introduction naming the properties, each
linked to its property page, and saying what is determined: which combinations of them occur.
Then the implications between them, each linked to its theorem page; which combinations occur
and which do not, and whether anything beyond ZFC is needed; and the examples: each example
space linked to its page, with exactly the properties it has and lacks, and how the examples
combine (for instance by disjoint sums, linking the operator or the theorems). Every count or
"none of these … can be omitted" must be exactly true of the listed examples. Write
"combination of properties", "example", never "row", "slice" or "base space".

## Links

Relative Markdown links to the content file. The link text is the thing's name or statement,
never its id; put a negation inside the link text ("[not Lindelöf](…)").

| from | to | link |
|---|---|---|
| `spaces/a/index.md` | space `b` | `[Sorgenfrey plane](../b/index.md)` |
| `spaces/a/<p>.md` | theorem `t` | `[separable metrizable spaces are second countable](../../theorems/t.md)` |
| `spaces/a/<p>.md` | property `q` | `[Lindelöf](../../properties/q.md)` |
| `theorems/t.md` | theorem `u` | `[…](u.md)` |
| `properties/p.md` | property `q` | `[separable](q.md)` |
| `slices/s.md` | space `b`, theorem `t`, property `q` | `[one-point space](../spaces/b/index.md)`, `(../theorems/t.md)`, `(../properties/q.md)` |

A link to a file that does not exist fails the site build.

## Mathematical typesetting

- Inline maths `$…$`, display maths `$$…$$` on lines of their own. Mathematics always goes in
  maths mode, including single letters ($X$, $p$) and numbers in formulas.
- Standard LaTeX that MathJax supports (`\mathbb`, `\mathcal`, `\mathfrak`, `\setminus`,
  `\subseteq`, `\bigcup`, `\emptyset`, `\overline`, `\le`, `\ne`, `\varepsilon`, `\dots`,
  `\sqcup`, `\times`). No macros of our own.
- Fixed notation: $\mathbb{N} = \{0, 1, 2, \dots\}$, $\mathbb{Q}$, $\mathbb{R}$; $I = [0, 1]$;
  intervals $(a, b)$, $[a, b)$, $[a, b]$; balls $B(x, r)$; closure $\overline{A}$; disjoint sum
  $X \sqcup Y$; product $X \times Y$; the continuum $\mathfrak{c}$. In an ordered space write
  the order as $<$, open intervals as $(p, q)$ and rays as $\{s : s < q\}$; for the
  lexicographic square define the order once, $(a, b) < (c, d)$ iff $a < c$, or $a = c$ and
  $b < d$, and do not write $\times_\ell$. Write the Sorgenfrey line as $\mathbb{S}$.
- Property names as words in prose ("Hausdorff", "first countable"); T₂ only as an alternative
  name on the property page.

## Examples

**Before** (lexicographic square, Description):

> A compact, first countable Hausdorff space that is not separable. It is the S1 base space for
> the row "first countable, Lindelöf, Hausdorff, but not separable". The book's Example 48 is
> this space. In Lean it is `TopologyByExample.LexicographicSquare`.

**After:**

> The space is [compact](…), [first countable](…) and [Hausdorff](…) but
> [not separable](…): the vertical segments $\{x\} \times (0, 1)$, $x \in I$, are uncountably
> many pairwise disjoint nonempty open sets. So compactness and first countability together do
> not imply separability. Since [compact spaces are Lindelöf](…) and
> [Lindelöf metrizable spaces are separable](…), it is not metrizable.

**Before** (a value page): "Being Lindelöf and not separable, it is not metrizable (both
derived)."

**After:** "Being Lindelöf and not separable, it is not metrizable, since
[Lindelöf metrizable spaces are separable](../../theorems/lindelof-metrizable-implies-separable.md)."
