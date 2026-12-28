---
name: 'Simultaneous clopen annuli'
order: 6
status: lean
lean: TopologyByExample.FibrePatches.branches
---
## Statement

Suppose the rows and labels of a request are given, and
$(a_0,a_1)$ lies in the closure of every row of code pairs. Suppose
$a_b$ never occurs on side $b$. There are common columns $i_n$
such that the children $x^b_{n i_n}$ meet the local requirements of
the [recursive construction](branches.md) at $(a_b,y_b)$ on each side.

## Proof

Starting with $m_0=0$, choose $i_n$ with both selected codes
in their cylinders $[a_b|m_n]$. Choose $m_{n+1}>m_n$ large enough
that neither selected code belongs to its cylinder of length $m_{n+1}$.
On side $b$ take
$$
V_n^b=[a_b|m_n]\setminus[a_b|m_{n+1}].
$$
These sets are clopen, disjoint on each side, and shrink to the
desired code. The label requirement holds throughout each row. $\blacksquare$
