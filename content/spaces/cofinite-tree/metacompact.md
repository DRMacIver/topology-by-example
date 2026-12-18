---
value: true
status: lean
lean: instance
---
For each group of siblings, take the group together with all its
descendants. This set is open, since it contains all the children
of each block it meets.

Given an open cover, choose a member containing the root. For each
group of siblings choose finitely many members covering the group,
which is possible since one member meeting the group covers all but
finitely many siblings. Intersect each of these finitely many members
with the open set just described for that group.

These intersections and the chosen neighbourhood of the root form
an open refinement covering the tree. Each point has only finitely
many steps on its path down the tree from the root. Only the sibling
groups along those steps can contribute intersections containing the
point, so the refinement is point finite. $\blacksquare$
