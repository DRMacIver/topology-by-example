# Countability on neighbourhoods

The following deductions were checked in Lean. The first three
concern π-bases. The last two concern networks.

1. If the isolated points are dense and the space is locally ccc,
   every point has an open neighbourhood with a countable π-base.
   Indeed, take the interior of a ccc neighbourhood. Its isolated
   points are still dense and their singletons are pairwise disjoint.
   Thus the space is locally separable and has countable π-character.
2. If a space with a σ-locally finite π-base has a weakly Lindelöf
   subspace, only countably many members of the π-base meet the
   subspace. Each locally finite layer restricts to a locally finite
   family of open sets there. Its nonempty members, counted with their
   indices, form a countable family. Keeping those inside the interior
   of the subspace gives a countable π-base for the interior, since its
   open sets are open in the ambient space. Apply this to each Lindelöf
   neighbourhood. In particular, no hereditary assumption on
   Lindelöfness is needed.
3. With dense isolated points, a σ-locally finite network gives a
   σ-locally finite π-base. Take the nonempty interiors of its members.
   Every isolated singleton already occurs in the network.
4. With Lindelöf neighbourhoods a σ-locally finite network restricts
   to a countable network on each such neighbourhood. Use the same
   restriction theorem and the Lindelöf bound for a σ-locally finite
   $k$-network.
5. A strongly Fréchet–Urysohn space with locally countable
   $k$-networks is locally second countable. Use heredity of strong
   Fréchet–Urysohn selection and the first countability criterion for
   Fréchet–Urysohn spaces with property α₄ and a σ-locally finite
   $k$-network. A countable $k$-network in a first countable space
   gives a countable base.

The arguments are in `Theorems/LocalPiBaseCriteria`, `LocalIsolatedPi`,
`LocalLindelofNetworks` and `LocalNetworkLimits`.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
