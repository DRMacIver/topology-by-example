---
value: false
status: lean
lean: TopologyByExample.Tangora.not_semiregularSpace
---
## Proof

Fix an irrational $c$. The set $E=\mathbb Q\cup\{c\}$ is open. If an open set $V$ contains $c$, it contains all rationals in some ordinary open interval $I$ about $c$. Every neighbourhood of every point of $I$ meets $I\cap\mathbb Q$, since it contains points of one of the two dense rational classes near its centre. Thus $I\subseteq\overline V$. As $I$ is open, $I\subseteq\operatorname{int}\overline V$. If $V$ is regular open, it contains $I$, including irrational points other than $c$. Therefore $E$ contains no regular open neighbourhood of $c$. $\blacksquare$
