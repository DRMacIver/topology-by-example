---
property: sequential
value: false
status: lean
when: [ultrafilter]
lean: TopologyByExample.MarkedFanWedge.Fans.not_sequential
lean_proof: "by subst c; exact TopologyByExample.MarkedFanWedge.Fans.not_sequential"
---
The set of marks accumulates at $p$. A sequence of marks tending
to $p$ would have indices eventually in every member of the free
ultrafilter. No such sequence exists. Each index would occur only
finitely often, and partitioning the infinite range into two infinite
sets gives one outside the ultrafilter whose complement the sequence
must eventually stay in. Away from $p$ each punctured copy contains
just one mark. Thus the set of marks is sequentially closed.
$\blacksquare$
