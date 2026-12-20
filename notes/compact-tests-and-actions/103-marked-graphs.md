# Review correspondence for TBE-J-00103

The proofs are in the eight Theorems.MarkedGraph modules and
Spaces.MarkedGraphExamples. The interval observation in Section 2 uses
FG.exists_starNbhd_subset and FG.exists_openEdgeInterval_subset
in CWCompact1D.

Prefix MG means TopologyByExample.MarkedGraph, MC means
TopologyByExample.MarkedCoarsening, FG means
TopologyByExample.CWComplexes.FinGraph. Public declarations and
dependencies are in the metadata. Lower-case helper names inside
parentheses below are internal lemmas in the indicated files.

## Mathematical claims

* §1 and abstract. For the table and the three placements see §7. The
  comparison with disjoint circles is TBE-J-00096 and MC.circles_fixed_iff.
  No mathematical result is imported from Chinen or Espínola and Kirk.
  Their topics are given solely as background from zbMATH Open Zbl
  1245.54014 and 1095.54012.
* §2. FG.Space, FG.edge, FG.continuous_iff, FG.continuous_edge, FG.openEdge,
  FG.deg and FG.GraphReach specify the graph convention. MG.Incident,
  MG.NoIsolates, MG.vertices, MG.Realize, MG.Full, MG.metrizable and
  MG.closed_vertices specify the marked construction. Ordinary compactness
  and Hausdorffness are instances on FG.Space in CWCompact1D. Proposition
  2.1 uses MC.isCompact_iff, MG.probes, MC.continuous_of, MC.restore,
  MC.isGδ_singleton_iff, MG.uncountable, MG.countable_preimage_edge,
  MG.large_edge, MG.large, MG.dimension, MC.coveringDimLe_iff. Map
  restoration is also MC.continuous_between_iff. Lemma 2.2 is MG.maps_marks,
  via MC.constant_of_unmarked, and MC.continuous_of_mapsTo with finite fibres.
* §3. MG.reach_of_avoids in MarkedGraphCut uses the membership formula
  (side_edge), compact projection (closed_side), complementary colours
  (clopen_side). The proof colours all edges at once. It needs no injectivity
  at the ends of a loop. Corollary 3.2 is MG.fixedPointProperty_of_bridge
  in MarkedGraphPartial.
* §4. MG.AvoidsEdges and MG.avoidsEdges_of_map in MarkedGraphCut.
  MG.extension and MG.extends_iff in MarkedGraphRoutes. Interior avoidance
  and finite fibres on individual walks are proved by (Route.symm),
  (Route.trans), (route_edge), (route_of_reach), (routes). Products of
  binary path concatenations implement the successive affine traversals.
  The same choice for every compatible marking is
  MG.simultaneous_extension in MarkedGraphPartial.
* §5. MG.fixedPointProperty_iff in MarkedGraphRoutes reduces to the finite
  map test. MG.TreeModuloLoops, MG.not_avoidsEdges (first_step,
  toward_image, misses_edge), MG.fixedPointProperty_iff_tree
  (avoiding_of_disconnected, avoiding_of_cycle), MG.reach_nonloops and
  MG.fixedPointProperty_iff_delete_loops in MarkedGraphTree give both
  directions, including literal deletion of all loops from every permitted
  edge set.
* §6. MG.Recognizable, MG.Matches, MG.Matches.endpoints, MG.unmark,
  MG.unmark_marks, MG.induced and MG.closed_edge in MarkedGraphRecognition.
  Local splitting and punctured connected neighbourhoods use the four FG
  degree and open-edge lemmas in the metadata. Vertices use (on_vertex,
  inverse_vertices), open edges use (on_edge, inverse_edges) in both
  directions. MG.Signed, MG.Matches.signs, MG.orient, MG.linear,
  MG.linearEquiv, MG.linearHomeomorph, MG.lift, MG.lift_vertex, MG.lift_edge
  and MG.homeomorphic_iff in MarkedGraphLift give the converse including
  arbitrary orientations on loops. Corollary 6.2 follows from
  MG.fixed_of_lift, MG.injective_edge, MG.fixed_on_nonloop,
  TopologyByExample.UnitInterval.exists_isFixedPt and
  MG.homeomorphismFixedPointProperty_iff in MarkedGraphSymmetry.
* §7 and web essay. MarkedGraphExamples, MG.Double.graph, Near, Far and
  Central. MG.Double.noIsolates, recognizable, connected, connected_pair
  and dimension_pair plus MC.compact, MG.probes give the common properties.
  MG.Double.near_fpp uses the bridge test. MG.Double.far_hfpp counts two
  distinct incident edges, and far_not_fpp uses exactly the displayed
  tuple via MG.not_fixedPointProperty_of_avoids. Central case uses exactly
  the two transpositions in MG.Double.central_not_hfpp. MG.Double.trichotomy
  states all six answers. The essay's initial fibre argument is Lemma 2.2,
  its moving cut is Lemma 3.1, and the concluding classification is
  Theorem 5.1.
* The six site theorem pages correspond respectively to MG.extends_iff,
  MG.fixedPointProperty_iff_delete_loops, MG.homeomorphic_iff,
  MG.homeomorphismFixedPointProperty_iff, MG.fixedPointProperty_of_bridge,
  and MG.Double.trichotomy. Auxiliary assertions are those of §§2–7.

## Prior work and limitations

The earlier circle paper supplies compact test invariance, dimension and
maps. The present argument changes the ambient object to an arbitrary
finite multigraph. No criterion for all continuous maps with an arbitrary
partial marking is asserted. The avoiding-walk condition suffices for an
extension preserving a partial marking. Its necessity for a general
fixed-point-free self-map is used only for the full marking. Neither of
the two indexed outside references is used to justify a mathematical step.
No priority
claim. The new cases do not meet a targeted unresolved catalogue statement
found in the search.

Prepared by Codex (OpenAI's AI model) under the direction of David R. MacIver.
