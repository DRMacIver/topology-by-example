---
name: 'Testing Borel selections with open covers'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.borel_transfer
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figures 1 and 2
---
## Statement

Write $\mathcal B,\mathcal B_\Omega,\mathcal B_\Gamma$ for the
countable Borel [covers, $\omega$-covers and $\gamma$-covers](gamma-and-omega-covers.md)
of a space $X$. Fix any one of these three cover conditions at
each end of any [selection principle](selection-principles.md)
$S_1$, $S_{\mathrm{fin}}$ or $U_{\mathrm{fin}}$.

The Borel selection principle holds on $X$ if and only if the
corresponding open selection principle holds for every second
countable topology on the underlying set whose open sets are
Borel in $X$.

## Proof

In such a topology each open cover has a countable subcover.
For an $\omega$-cover apply this to the covers by powers of the
members on each finite power and combine the choices. For a
$\gamma$-cover any countably infinite subfamily works. Passing
to subfamilies preserves the absence of finite subcovers. Apply
the Borel principle to the resulting sequence. The selected
sets, including any finite unions, are open in the auxiliary
topology.

Conversely, given a sequence of countable Borel covers, generate
a topology with all their members as a subbasis. Finite intersections
give a countable base, so every open set is Borel. The open principle
therefore supplies the selections. The output family is countable
and all its members are Borel in the original topology. $\blacksquare$
