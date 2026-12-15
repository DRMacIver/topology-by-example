---
value: true
status: lean
lean: TopologyByExample.RigidTreeRefinement.extremallyDisconnected
---
Let $U$ be open. We show that $\overline{U}$ is open in the rigid tree layer, hence open here:
for every $x \in \overline{U}$ the set $\{d : xd \in \overline{U}\}$ belongs to $u_x$.

*Case $x \in U$ nonempty.* Already $\{d : xd \in U\} \in u_x$.

*Case $x = \varnothing \in U$.* Take $V$ open in the layer with $\varnothing \in V$ and
$V \setminus L \subseteq U$. As shown in the [proof of non-semiregularity](semiregular.md),
$V \subseteq \overline{U}$, and $\{d : d \in V\} \in u_\varnothing$.

*Case $x \notin U$.* Suppose $\{d : xd \in \overline{U}\} \notin u_x$, so that
$\{d : xd \notin \overline{U}\} \in u_x$. Let $W = \{x\} \cup (T \setminus \overline{U} \setminus \{\varnothing\})$.
Then $W$ is open in the layer: at $x$ by assumption, and at a nonempty word $y \notin \overline{U}$
because $T \setminus \overline{U}$ is open and the children of $y$ are nonempty. So $W$ is an open
set containing $x \in \overline{U}$, and it must meet $U$; but $W \cap U \subseteq \{x\} \cap U = \emptyset$,
a contradiction. $\blacksquare$
