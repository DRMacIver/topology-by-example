---
name: 'A rich system of patches'
order: 8
status: lean
lean: TopologyByExample.FibrePatches.scheduled_rich
---
## Statement

For every label space $Y$ the [schedule](schedule.md) gives
a rich system. At code $r_\xi$ every label has children with codes
in $D$ and the same label. Points over $D$ and the codes $s_\xi$
are childless.

## Proof

At each stage use [simultaneous annuli](annuli.md) to specify the
children at its two targets. For each label $y$ use the same method
at $(r_\xi,y)$ with a dense sequence in $D$ and constant label $y$.
This only needs the approximation and avoidance hypotheses of that
lemma. Give no other points children.

No point is given children twice. A child at a target, if itself
assigned children, must have received them at an earlier stage
since its code is forbidden from this stage onwards. The children
over $D$ receive none. Thus the child relation is well founded.
The [recursive construction](branches.md) applies and the selected
children [converge](convergence.md). At each request their codes
avoid the chosen targets, as required. $\blacksquare$
