# Fully T₄ / fully normal promotion audit

Date: 2026-12-01. Scope: all 197 current rows, including Mysior plane,
with the independently reviewed full-normality-transfers parcel overlaid.
Only ignored scratch copies were edited. No canonical content, imported source
layer, or pinned difference was changed.

## Result

Both columns are ready for promotion subject to one newly pinned book error:

| Column | True | False | Unknown |
|---|---:|---:|---:|
| fully-t4 | 106 | 91 | 0 |
| fully-normal | 75 | 122 | 0 |

The real `content.grid` comparison was run with `load_references()` and
`book_claims()`, on a scratch content copy with these two roles changed to main.
Thus source identities, every representative's crossIDs, source deduction,
book bundle interpretation, and normal disagreement flags all used the same
code as promotion's canonical checks. Exactly one new flag was returned.
Mysior contributes false in both columns, derived from its nonnormality.

Comparison coverage counts source claims rather than distinct content rows:

| Column | π-Base true | π-Base false | Book true | Book false | Book unknown |
|---|---:|---:|---:|---:|---:|
| fully-t4 | 106 | 76 | 61 | 50 | 13 |
| fully-normal | 73 | 109 | 50 | 62 | 12 |

All π-Base claims agree. All fully-normal book claims agree. Source unknowns
are not contradictions and need no pinned difference.

## Definition and crossID audit

The book's p.23 definition uses point-stars; fully normal adds T₁ to fully T₄.
Its p.165 discussion explicitly calls these point-star refinements and specifies
that the refining cover is open. Both pages were re-read from the second-edition
reference copy. This agrees with the formal definition.

π-Base uses swapped labels: P000034 is called Fully normal and explicitly lists
open barycentric refinements (point-stars) as an equivalent definition; P000035
is P000034 plus T₁ and says the book calls that fully normal. Therefore our
fully-t4→P000034 and fully-normal→P000035 crossIDs are correct. Neither canonical
property has `book_bundles`; fully-normal already includes its T₁ conjunct in
its Lean expression. No extra Hausdorff/T₁ factor should be added to fully-t4.

## The sole mismatch: Sierpiński space / fully-t4

- Canonical: true, Lean-derived via normal + paracompact → fully T₄.
- π-Base S000010/P000034: true (deduced).
- Book Example 11, General Reference Chart, printed p.195: false (0).
- The chart cell was independently inspected visually in the page strip:
  row 11, column 5 (Fully T₄), is unequivocally 0. The neighbouring column 4
  (Fully normal) is also 0. This is not a transcription mistake.

The fully-T₄ chart entry is a mathematical error, not a convention difference.
Every open cover of Sierpiński space contains the whole space: the only open
set containing its closed point 0 is {0,1}. Hence the one-member cover
{{0,1}} is itself an open point-star refinement of any given cover. Fully
normal nevertheless fails, because the space is not T₁. This also explains
why no alteration to the fully-normal entry is needed. The proof works for
both point-star and ordinary star refinements, so that naming distinction
cannot explain the erroneous entry.

Suggested exact new pinned difference (coordinator to add after promotion):

```yaml
- slice: null
  source: grid
  kind: cell
  subject: sierpinski-space/fully-t4
  ours: "true"
  theirs: "steen-seebach-2e#11 says false, we say true"
  note: >-
    The General Reference Chart (p.195, Example 11) marks fully T₄ as 0;
    visual reinspection confirms the printed entry. Every open cover of
    Sierpiński space contains the whole space, since this is the only open
    set containing its closed point. The singleton cover consisting of the
    whole space is therefore an open point-star refinement. The canonical
    value is Lean-verified, and π-Base S000010/P000034 agrees. Fully normal
    still fails because the space is not T₁.
```

Add the corresponding source-layer README erratum describing this printed
error, but leave the imported chart unchanged. Do not alter π-Base or either
crossID. No other mismatch needs resolving before these two promotions.

## Reproduction and evidence

- `work/fullnormal-promotion-audit/check.py`: fresh scratch overlay, role switch,
  canonical comparison machinery.
- `work/fullnormal-promotion-audit/cells.json`: all 394 compared cells and sources.
- `work/fullnormal-promotion-audit/summary.txt`: counts and sole discrepancy.
- `work/fullnormal-promotion-audit/definition-p23.txt` and `definition-p165.txt`:
  locally extracted definition pages (reference material, untracked).
- Inspected chart strip: `work/steen-seebach-2e/charts/strips/general-p210-s01-a.png`.

This report was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
