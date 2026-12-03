---
name: Two connected colour classes
status: lean
lean: TopologyByExample.MisraAllPairs.isConnected_colour_fibre
---
## Statement

Colour $X_0 = E_0$ by giving $a$, all $a$-sheet cells $a_{\alpha\beta}$, and all row points $c_\alpha$ colour $0$, and giving $b$ and all $b$-sheet cells $b_{\alpha\beta}$ colour $1$. Inductively, given a colouring of $X_n$, colour $X_{n+1}$ by retaining the colours on $X_n$, giving each apex of an attached copy the colour of its attachment point, and giving all non-apex points of the copy attached along $(x, y)$ the colour of $x$. These assignments agree along the bonding maps and define a colouring of $X_\omega$. Each of the two colour classes is a nonempty connected subset of $X_\omega$.

## Proof

At each attachment step, the colouring on each copy agrees with the old colouring at both apices, so it descends to a well-defined colouring of $X_{n+1}$ preserving colours along $i_n$. Consequently it descends to a colouring of $X_\omega$. Each colour class is nonempty: class $0$ contains $j_0(a)$ and class $1$ contains $j_0(b)$.

Let $C$ be one of the two colour classes, and let $f : C \to \mathbb{R}$ be continuous. Take any two points $z, w \in C$, and represent them at finite stages as $z = j_m(x')$ and $w = j_k(y')$. Pushing both forward along the bonding maps to stage $n = \max(m, k)$ gives representatives $x, y \in X_n$ with $j_n(x) = z$ and $j_n(y) = w$. Since bonding maps preserve colours, $x$ and $y$ have the same colour as $C$.

In $X_{n+1}$, every point of the copy of $E_0$ attached along $(x, y)$ has that same colour: both apices have the colour of $x$ and $y$, and all non-apex points take the colour of $x$. Composing the copy's canonical map into $X_{n+1}$ with $j_{n+1}$ therefore yields a continuous map $g : E_0 \to C$ with $g(a) = j_n(x) = z$ and $g(b) = j_n(y) = w$. The composite $f \circ g : E_0 \to \mathbb{R}$ is continuous and hence [takes equal values at $a$ and $b$](../../../theorems/misra-e0-apex-identification.md), giving $f(z) = f(w)$.

Thus every continuous real-valued function on $C$ is constant. Since $C$ is nonempty, $C$ is connected: if $C$ were the union of two disjoint nonempty relatively open subsets, assigning $0$ on one and $1$ on the other would yield a nonconstant continuous real-valued function on $C$. $\blacksquare$

Each colour class in fact contains at least two points: class $0$ contains $j_0(a)$ and $j_0(a_{0,0})$, and class $1$ contains $j_0(b)$ and $j_0(b_{0,0})$, which are distinct because [$j_0$ is an embedding](closed-stages.md).
