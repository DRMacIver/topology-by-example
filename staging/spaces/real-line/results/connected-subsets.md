---
name: The connected subsets are the intervals
status: lean
lean: TopologyByExample.RealLine.isPreconnected_iff_ordConnected
order: 1
references:
  - {source: willard, locator: "26.9", note: "connectedness of the real line"}
---
## Statement

A set $C \subseteq \mathbb{R}$ is not the union of two disjoint nonempty sets
open in $C$ if and only if $[a, b] \subseteq C$ for all $a, b \in C$.

## Proof

*If $C$ contains $[a, b]$ for all $a, b \in C$.* Suppose that $C = A \cup B$
with $A$ and $B$ disjoint, nonempty and open in $C$. Choose $a \in A$ and
$b \in B$. They are distinct; exchanging the roles of $A$ and $B$ if necessary,
$a < b$. Then $[a, b] \subseteq C$. The set $A \cap [a, b]$ contains $a$ and is
bounded above by $b$; let $s$ be its supremum, so $a \le s \le b$ and $s \in C$.

*Case $s \in A$.* Then $s \ne b$, so $s < b$. Since $A$ is open in $C$, there is
$\varepsilon > 0$ with $(s - \varepsilon, s + \varepsilon) \cap C \subseteq A$.
A point $t$ with $s < t < \min(s + \varepsilon, b)$ lies in $[a, b] \subseteq C$,
so in $A \cap [a, b]$, and $t > s$, contrary to the choice of $s$.

*Case $s \in B$.* Since $B$ is open in $C$, there is $\varepsilon > 0$ with
$(s - \varepsilon, s + \varepsilon) \cap C \subseteq B$. Every $t \in A \cap [a, b]$
satisfies $t \le s$ and $t \notin B$, so $t \notin (s - \varepsilon, s]$, that is,
$t \le s - \varepsilon$. So $s \le s - \varepsilon$, which is false.

Both cases are impossible, so no such $A$ and $B$ exist.

*If $a, b \in C$ and $c \in [a, b] \setminus C$.* Then $a < c < b$. The sets
$A = \{x \in C : x < c\}$ and $B = \{x \in C : x > c\}$ are open in $C$, being
traces of open rays, disjoint, nonempty (they contain $a$ and $b$), and their
union is $C$, since $c \notin C$. $\blacksquare$

In particular, removing any point $c$ from the line leaves a set that is not
connected, since $c - 1$ and $c + 1$ remain and $c$ does not.
