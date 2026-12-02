---
name: Countable spaces are Rothberger
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.rothberger_of_countable
references:
- source: tsaban-2011-selection-survey
  locator: §1, pp. 1–5
---
## Statement

Every countable space is [Rothberger](selection-principles.md).

## Proof

The empty space has no cover under the stated convention, so the property is vacuous there.
Otherwise enumerate the space as $x_0,x_1,\ldots$, allowing repetitions.
For a sequence of open covers $\mathcal U_n$, choose $U_n\in\mathcal U_n$ containing $x_n$.
The selected family covers every point, consists of open proper sets, and is nonempty. $\blacksquare$
