---
value: true
status: lean
lean: instance
---
## Proof

For a two-member open cover of the graph, each height has an interval about it whose entire graph beyond some ordinal lies in one cover member. Indeed, on the stationary fibre of that height, fix the cover member and a basic interval on a stationary subset by countability, then use the pressing-down lemma on the left endpoints of the chosen rectangles. The resulting intervals cover $[0,1]$. Normality and compactness of $[0,1]$ give a closed shrinking subordinate to these intervals on a common tail. The bounded clopen initial segment admits a disjoint clopen refinement: recursively partition it into bounded clopen pieces, shrinking the interval about its last point inside its chosen cover member whenever that point belongs to the graph. Together these refinements give normality of the graph. The quotient map is closed, since saturating a closed set adds only those closed exceptional fibres it meets. A closed continuous surjection preserves normality: pull disjoint closed sets back, separate them by open sets upstairs, and take the complements of the images of the two closed complements. $\blacksquare$
