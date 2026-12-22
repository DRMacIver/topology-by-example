---
value: true
status: lean
lean: TopologyByExample.ConnectedBabelCube.injectivelyPathConnectedSpace
---
For points $a, b$ of a finite space write $N_a$ for the smallest open neighbourhood of $a$, the
intersection of its finitely many open neighbourhoods; so $b \in N_a$ if and only if
$a \in \overline{\{b\}}$.

*Paths in the factors.* Every factor $X \in \mathcal{K}$ is path connected, since
[finite spaces are Alexandrov](../../theorems/finite-implies-alexandrov.md),
[Alexandrov spaces are locally path connected](../../theorems/alexandrov-implies-locally-path-connected.md)
and [connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md).
Paths in the factors combine coordinatewise into paths in $\mathcal{C}$, so $\mathcal{C}$ is path
connected, and in particular connected. It remains to make the paths injective.

*Three kinds of factors.* For $k \ge 2$ let $\Lambda_k$ be the space of $k + 1$ points
$a_1, \dots, a_k, \top$ whose open sets are $\emptyset$ and the sets containing $\top$; and for
$k \ge 3$ let $F_k$ be the space of $k + 1$ points $\bot, m_1, \dots, m_k$ whose open sets are
$F_k$ and the sets of points $m_i$ (the *tips*). Both are T₀: $\{\top\}$, $\{a_i, \top\}$ and
$\{m_i\}$ are open. Both are connected: in $\Lambda_k$ every nonempty open set contains $\top$, and
in $F_k$ an open set containing $\bot$ is all of $F_k$. In $F_k$ the point $\bot$ lies in the
closure of every point, and in $\Lambda_k$ no point does, since $N_{a_i} = \{a_i, \top\}$ and
$N_\top = \{\top\}$; so no $F_k$ is homeomorphic to any $\Lambda_l$. Let $P = \{X_1, X_2, \dots\}$
be the factors homeomorphic to $\Lambda_k$ for even $k$, $Q = \{Y_1, Y_2, \dots\}$ those
homeomorphic to $\Lambda_k$ for odd $k$, and $R = \{Z_1, Z_2, \dots\}$ those homeomorphic to $F_k$
for some $k \ge 3$: three disjoint infinite sets of factors. Let $(r_j, s_j)$, $j \ge 1$, list the
open intervals with rational endpoints $0 < r_j < s_j < 1$, and let $\delta_n = 1/(n + 3)$.

*Leaving a neighbourhood.* Let $X$ be a connected finite space and $a \in X$ with $N_a \neq X$.
The open set $N_a$ is nonempty and not all of $X$, so it is not closed, and its closure, the union
of the closures of its points, contains a point $d \notin N_a$; that is, $d \in \overline{\{c\}}$
for some $c \in N_a$. In a factor of $P$ or $Q$ every point $a$ has $N_a \neq X$.

*The path.* Let $x \neq y$ in $\mathcal{C}$. Define $\gamma : [0, 1] \to \mathcal{C}$ by its
coordinates.

1. On $X_n \in P$, with $a = x_{X_n}$ and $c_n \in N_a$, $d_n \in \overline{\{c_n\}} \setminus N_a$
   as just found: $\gamma_{X_n}(0) = a$, $\gamma_{X_n}(t) = c_n$ for $0 < t < \delta_n$,
   $\gamma_{X_n}(t) = d_n$ for $\delta_n \le t \le 1 - \delta_n$, and on $[1 - \delta_n, 1]$ a path
   from $d_n$ to $y_{X_n}$. On $[0, \delta_n]$ this is continuous: an open set containing $a$ or
   $d_n$ contains $c_n$, so the preimage of an open set is one of $\emptyset$, $(0, \delta_n)$,
   $[0, \delta_n)$, $(0, \delta_n]$, $[0, \delta_n]$. By the pasting lemma $\gamma_{X_n}$ is
   continuous. The open set $A_n = \gamma_{X_n}^{-1}(N_a)$ contains $[0, \delta_n)$ and is
   contained in $[0, \delta_n) \cup (1 - \delta_n, 1]$, since $d_n \notin N_a$.
2. On $Y_n \in Q$, the same construction with $t$ replaced by $1 - t$ and the roles of $x$ and $y$
   exchanged: the open set $B_n = \gamma_{Y_n}^{-1}(N_{y_{Y_n}})$ contains $(1 - \delta_n, 1]$ and
   is contained in $[0, \delta_n) \cup (1 - \delta_n, 1]$.
3. On $Z_j \in R$, choose a tip $q_j$ different from $x_{Z_j}$ and $y_{Z_j}$ (there are at least
   three tips) and let $\gamma_{Z_j}$ be $x_{Z_j}$ on $[0, r_j/2)$, $\bot$ on
   $[r_j/2, r_j] \cup [s_j, (1 + s_j)/2]$, $q_j$ on $(r_j, s_j)$ and $y_{Z_j}$ on
   $((1 + s_j)/2, 1]$. The only open set containing $\bot$ is $Z_j$, and the preimage of a set of
   tips is the union of those of the sets $[0, r_j/2)$, $(r_j, s_j)$ and $((1 + s_j)/2, 1]$ on
   which $\gamma_{Z_j}$ takes a value in it, which is open. So $\gamma_{Z_j}$ is continuous, and
   $\gamma_{Z_j}^{-1}(\{q_j\}) = (r_j, s_j)$.
4. On every other factor $X$, any path from $x_X$ to $y_X$.

Then $\gamma$ is continuous, since each coordinate is, and runs from $x$ to $y$.

*Injectivity.* Let $0 \le s < t \le 1$. If $0 < s < t < 1$, some $(r_j, s_j)$ contains $s$ but
not $t$, and $\gamma_{Z_j}(s) = q_j \neq \gamma_{Z_j}(t)$. If $s = 0 < t < 1$, choose $n$ with
$\delta_n < t < 1 - \delta_n$; then $\gamma_{X_n}(t) = d_n \notin N_{x_{X_n}}$, so
$\gamma_{X_n}(t) \neq x_{X_n} = \gamma_{X_n}(0)$. If $0 < s < t = 1$, the factors $Y_n$ give the
same with the roles of $0$ and $1$ exchanged. If $s = 0$ and $t = 1$, then
$\gamma(s) = x \neq y = \gamma(t)$. $\blacksquare$
