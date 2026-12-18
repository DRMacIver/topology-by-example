---
value: true
status: lean
lean: TopologyByExample.SeparableLevels.semiregularSpace
---
## Proof

The basic open sets form a base, so it suffices to show that each basic open set $B$ is
regular open, that is, equal to the interior of its closure. Let $B$ prescribe the bits $p$ on a
finite set $F$ of coordinates. The inclusion $B\subseteq\operatorname{int}\overline B$ holds because $B$ is open. Conversely let $w\in\operatorname{int}\overline B$ and suppose $w\notin B$. Then for some $i\in F$
the coordinate $i$ is undefined at $w$ or has a bit different from $p(i)$.

If $i$ is defined at $w$ with a different bit, the open set where $i$ is defined and has the bit
of $w$ is a neighbourhood of $w$ missing $B$, contradicting $w\in\overline B$.

If $i$ is undefined at $w$, choose a basic open set $O\ni w$ inside $\overline B$. It prescribes
no bit at $i$, so by independence of the columns it contains an ordinary point $y$ of level
$(0,0)$ whose bit at $i$ is the opposite of $p(i)$. The open set where $i$ is defined and equal
to that bit is a neighbourhood of $y$ missing $B$, so $y\notin\overline B$, contradicting
$O\subseteq\overline B$. $\blacksquare$
