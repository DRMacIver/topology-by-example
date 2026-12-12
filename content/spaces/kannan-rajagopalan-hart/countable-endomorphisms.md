---
value: true
status: lean
lean: instance
---
We show that every continuous self-map $f$ is constant or the identity. Since there are countably many points, this suffices.

First suppose $f(x)=y\ne x$ for nodes $x,y$, and $u_x$-many children of $x$ map into the tree of $y$. Then $u_x$-many map to $y$. Otherwise, project each image strictly above $y$ to the first letter after $y$, assigning any default letter elsewhere. This would send $u_x$ to $u_y$. Indeed, for every $S\in u_y$, the node $y$ together with the cones of its children indexed by $S$ is the trace of a neighbourhood on its tree. Continuity forces the projected letters into $S$ on a large set.

Consequently, whenever an open set of moved points meets an odd tree, it contains a nonempty open patch there on which $f$ is constant. If any image there lies in an odd tree, restrict to its open preimage. Otherwise, if some image lies in an even tree, use the preimage of that tree together with its odd neighbours. In both cases the remaining images in the source tree lie in one tree, so the preceding argument makes each fibre relatively open. If only the two ends occur, separate them by open sets.

Every nonempty open patch in an odd tree has infinitely many closure points in each adjacent even tree. It contains a word $y$ of either prescribed positive depth parity, by following children. In arbitrarily late rows it contains infinitely many children of $y$, by the row condition on $u_y$. Each such row occurs as an assigned pair on the appropriate side, by reversing the bijections two letters at a time. Every neighbourhood of the corresponding even node meets the patch. Conversely, any open set meeting an even tree meets both odd neighbours.

For an open set $W$, consider the open set of moved points mapping into $W$. If nonempty, it meets every tree. Indeed, from an odd tree take a constant patch as above. Its closure maps to the same value by Hausdorffness, so in each adjacent tree at least one of its closure points is moved and maps into $W$. We can thus proceed in both directions indefinitely. Both ends belong to the closure of this open set.

If any node moves, let $t$ be its image. Applying the preceding paragraph to every neighbourhood of $t$ shows that both ends map to $t$, since no other image can be separated from $t$ and still be a limit of these images. Thus every moved node maps to the same $t$. The open set of points mapping away from $t$ consists of fixed points, and so does its closure. If nonempty it too meets every tree, since from an odd tree we can take a fixed closure point different from $t$ in each neighbour. Then both ends would be fixed, contradicting their common image. Hence $f$ is constant. If no node moves, the open set of moved points is empty because it misses every odd tree. $\blacksquare$
