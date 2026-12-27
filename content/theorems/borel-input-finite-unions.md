---
name: 'Changing the input of Borel finite-union selection'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.uFinite_borel_iff_ordinary
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Figure 2
---
## Statement

Let $\mathcal A$ and $\mathcal C$ each be one of the
[countable Borel cover classes](borel-selection-transfer.md)
$\mathcal B,\mathcal B_\Omega,\mathcal B_\Gamma$. Then
$$
 U_{\mathrm{fin}}(\mathcal A,\mathcal C)
 \iff U_{\mathrm{fin}}(\mathcal B,\mathcal C).
$$

## Proof

Restriction to $\mathcal A$ is immediate. Conversely, enumerate
each cover with no finite subcover and replace it by the family
of finite initial unions. This is a Borel $\gamma$-cover and still
has no finite subcover. Apply the principle with input $\mathcal A$
and unpack the choices. The unions are unchanged, so they satisfy
the prescribed output condition. $\blacksquare$
