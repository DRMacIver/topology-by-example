---
value: true
status: lean
lean: instance
---
Use all the singleton vertices and leaves, together with countable
open neighbourhood bases at the ends. For $+\infty$ take the end,
the vertices of height at least $i+1$ and the leaves of height at least
$i$, for $i\in\mathbb Z$. Reverse heights for $-\infty$.

For each $n$, the vertices and leaves of absolute height at most $n$,
with leaf depth at most $n$, form a closed discrete set. At a vertex
increase the depth threshold past $n$, and at an end take heights beyond
the specified interval. The corresponding singletons thus form a locally
finite family. These families cover all the singletons, and each basic
neighbourhood of an end can go in its own family.

Let $K$ be compact inside an open set $U$. For each end in $K$ choose
one of its basic neighbourhoods inside $U$. Removing these from $K$ leaves
a compact set $L$ containing neither end. Every countable subset of $L$
is closed. At each vertex $x$ outside the subset forbid the tags at $x$
of all its leaves, and at the ends use the complement of $L$. This complement is open
since the compact set $L$ lies in a Hausdorff space.
Thus any countably infinite subset of $L$ would be closed and discrete,
contradicting compactness. So $L$ is finite and its singletons complete
the required cover of $K$. $\blacksquare$
