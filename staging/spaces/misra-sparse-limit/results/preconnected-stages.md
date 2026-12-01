---
name: Preconnected subsets stay in finite stages
status: lean
lean: TopologyByExample.MisraSparse.EnumeratedLimit.preconnected_subset_stage
---
## Statement

If $C\subseteq X_\omega$ is preconnected and contains $j_n(x)$ for some $x\in X_n$, then $C\subseteq j_n(X_n)$.

## Proof

Every non-apex point of $E_0$ has a clopen neighbourhood avoiding both apices and invariant under all strand pairs. A countable invariant set containing any prescribed index is obtained by repeatedly adjoining its images and preimages under successor and $e$. Both maps are injective, so each step preserves countability. For a cell, use such a set of columns in its fixed row and sheet. For a row point, take the union of full row neighbourhoods over such a set of row indices. This union is clopen because countable unions of closed sets are closed in a P-space.

For a point born in a later copy, descend such a neighbourhood in that copy, giving a clopen patch empty on the preceding stage. Its Boolean indicator agrees at all pairs selected for the next attachments. Extend it constantly on subsequent copies and pull it back to earlier stages. The resulting compatible continuous functions descend to a Boolean map on the limit, taking value $1$ at the chosen new point and $0$ on the entire preceding stage.

A point outside $j_n(X_n)$ was born at a later stage, so this Boolean map separates it from $j_n(x)$. A continuous map from a preconnected set into a discrete space is constant. Hence no such point can belong to $C$. $\blacksquare$
