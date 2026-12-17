---
name: Normality gives complete normality in regular countably tight extremally disconnected spaces
kind: implication
hypotheses: [regular, extremally-disconnected, countable-tightness, normal]
conclusion: completely-normal
status: lean
lean: TopologyByExample.completelyNormal_of_extremallyDisconnected_countablyTight
---
## Statement

If $X$ is regular, extremally disconnected, countably tight and normal,
then $X$ is completely normal.

## Proof

We first show that in a regular, extremally disconnected, countably tight
space, separated sets $A,B$ have disjoint closures. A common closure point
would be in the closures of countable subsets $C\subseteq A$ and
$D\subseteq B$. Enumerate these as $c_n$ and $d_n$, allowing repetitions.
By regularity choose open neighbourhoods $U_n$ of $c_n$ and $V_n$ of
$d_n$ with $\overline{U_n}$ missing $\overline D$ and $\overline{V_n}$
missing $\overline C$. Then
$$
\bigcup_n\left(U_n\setminus\bigcup_{j\le n}\overline{V_j}\right)
\qquad\text{and}\qquad
\bigcup_n\left(V_n\setminus\bigcup_{j\le n}\overline{U_j}\right)
$$
are disjoint open neighbourhoods of $C$ and $D$. Extremal disconnectedness
makes their closures disjoint, a contradiction.

Now normality gives disjoint open neighbourhoods of $\overline A$ and
$\overline B$, as required. $\blacksquare$
