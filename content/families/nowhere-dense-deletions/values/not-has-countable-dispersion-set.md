---
property: has-countable-dispersion-set
value: false
when: [square]
status: lean
lean: TopologyByExample.ThinDeletion.square_no_dispersion
---
By [lifting a homeomorphism](../results/symmetries.md),
take $X=Y^2$ with $Y$ nontrivial, crowded, connected,
locally connected and Polish. Apply the
[punctured rectangle theorem](../results/rectangles.md)
to $Y\times Y$. Removing countably many points leaves an
uncountable connected set, so the complement of a countable
set is never totally disconnected. $\blacksquare$
