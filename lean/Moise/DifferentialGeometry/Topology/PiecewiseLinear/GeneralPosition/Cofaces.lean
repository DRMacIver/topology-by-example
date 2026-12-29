/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Split general position so vertex perturbation and intersection arguments build independently.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 DifferentialGeometry contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: DifferentialGeometry contributors
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.GeneralPosition.Basic

@[expose] public section

open Set Topology Metric

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

theorem isPLBall_zero_iff [FiniteDimensional ℝ E] {P : Set E} :
    IsPLBall 0 P ↔ ∃ p, P = {p} := by
  constructor
  · rintro ⟨f, hf⟩
    refine ⟨f (fun _ => 1), ?_⟩
    have himage : f '' Convexity.StdSimplex.coordinateSet ℝ (Fin 1) = P := hf.bijOn.image_eq
    have hsimplex : Convexity.StdSimplex.coordinateSet ℝ (Fin 1) = {fun _ => 1} := by
      ext x
      simp only [Convexity.StdSimplex.coordinateSet, mem_ofPred_eq, mem_singleton_iff,
        Fin.forall_fin_one, Fin.sum_univ_one, funext_iff]
      exact ⟨fun hx => hx.2, fun hx => ⟨hx.symm ▸ zero_le_one, hx⟩⟩
    rw [← himage, hsimplex, image_singleton]
  · rintro ⟨p, rfl⟩
    classical
    have : Subsingleton ({p} : Finset E) :=
      ⟨fun a b => Subtype.ext ((Finset.mem_singleton.mp a.property).trans
        (Finset.mem_singleton.mp b.property).symm)⟩
    have h := isPLBall_convexHull_of_affineIndependent ({p} : Finset E)
      (affineIndependent_of_subsingleton ℝ _) (n := 0) (by simp)
    simpa only [Finset.coe_singleton, convexHull_singleton] using h

theorem stdSimplexBoundary_one_eq_pair :
    stdSimplexBoundary 1 = {(![1, 0] : Fin 2 → ℝ), (![0, 1] : Fin 2 → ℝ)} := by
  have hleft : (![1, 0] : Fin 2 → ℝ) ∈ stdSimplexBoundary 1 := by
    change (![1, 0] : Fin 2 → ℝ) ∈ Convexity.StdSimplex.coordinateSet ℝ (Fin 2) ∧ ∃ i : Fin 2, (![1, 0] : Fin 2 → ℝ) i = 0
    refine ⟨⟨fun i => ?_, ?_⟩, 1, by norm_num⟩
    · fin_cases i <;> norm_num
    · norm_num [Fin.sum_univ_two]
  have hright : (![0, 1] : Fin 2 → ℝ) ∈ stdSimplexBoundary 1 := by
    change (![0, 1] : Fin 2 → ℝ) ∈ Convexity.StdSimplex.coordinateSet ℝ (Fin 2) ∧ ∃ i : Fin 2, (![0, 1] : Fin 2 → ℝ) i = 0
    refine ⟨⟨fun i => ?_, ?_⟩, 0, by norm_num⟩
    · fin_cases i <;> norm_num
    · norm_num [Fin.sum_univ_two]
  ext x
  constructor
  · rintro ⟨⟨_, hsum⟩, i, hi⟩
    rw [Fin.sum_univ_two] at hsum
    fin_cases i
    · change x 0 = 0 at hi
      apply mem_insert_of_mem
      apply mem_singleton_iff.mpr
      funext j
      fin_cases j
      · simpa using hi
      · change x 1 = 1
        linarith
    · change x 1 = 0 at hi
      apply mem_insert_iff.mpr
      left
      funext j
      fin_cases j
      · change x 0 = 1
        linarith
      · simpa using hi
  · intro hx
    rcases mem_insert_iff.mp hx with rfl | hx
    · exact hleft
    · rw [mem_singleton_iff] at hx
      exact hx ▸ hright

theorem isPLSphere_zero_iff [FiniteDimensional ℝ E] {P : Set E} :
    IsPLSphere 0 P ↔ ∃ a b, a ≠ b ∧ P = {a, b} := by
  constructor
  · rintro ⟨f, hf⟩
    have hleft : (![1, 0] : Fin 2 → ℝ) ∈ stdSimplexBoundary 1 := by
      rw [stdSimplexBoundary_one_eq_pair]
      exact mem_insert _ _
    have hright : (![0, 1] : Fin 2 → ℝ) ∈ stdSimplexBoundary 1 := by
      rw [stdSimplexBoundary_one_eq_pair]
      exact mem_insert_of_mem _ (mem_singleton _)
    refine ⟨f ![1, 0], f ![0, 1], ?_, ?_⟩
    · intro h
      have hvec := hf.bijOn.injOn hleft hright h
      have hzero := congrFun hvec 0
      norm_num at hzero
    · rw [← hf.bijOn.image_eq, stdSimplexBoundary_one_eq_pair, image_pair]
  · rintro ⟨a, b, hab, rfl⟩
    classical
    have hrange : Set.range (![a, b] : Fin 2 → E) = (({a, b} : Finset E) : Set E) := by
      ext x
      simp [or_comm]
    have hi := (affineIndependent_of_ne ℝ hab).range
    change AffineIndependent ℝ ((↑) : Set.range (![a, b] : Fin 2 → E) → E) at hi
    rw [hrange] at hi
    have h := isPLSphere_biUnion_erase ({a, b} : Finset E) hi (n := 0) (by simp [hab])
    simpa [hab, hab.symm, Set.pair_comm] using h

open Classical in
theorem geometricLink_space_eq_coface_vertices_of_card_le (K : Geometry.SimplicialComplex ℝ E)
    (s : Finset E) (hK : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1) :
    (SimplicialComplex.geometricLink K s).space = {w | w ∉ s ∧ insert w s ∈ K.faces} := by
  ext x
  constructor
  · intro hx
    obtain ⟨t, ht, hxt⟩ := (SimplicialComplex.geometricLink K s).mem_space_iff.mp hx
    obtain ⟨htne, hdis, hunion⟩ := (mem_geometricLink_faces_iff K).mp ht
    have hcard := hK (s ∪ t) hunion Finset.subset_union_left
    rw [Finset.card_union_of_disjoint hdis] at hcard
    have htcard : t.card = 1 := by
      have hpos := Finset.card_pos.mpr htne
      omega
    obtain ⟨w, rfl⟩ := Finset.card_eq_one.mp htcard
    rw [Finset.coe_singleton, convexHull_singleton] at hxt
    have hxw : x = w := hxt
    subst x
    refine ⟨fun hw => Finset.disjoint_left.mp hdis hw (Finset.mem_singleton_self w), ?_⟩
    simpa only [Finset.union_singleton] using hunion
  · rintro ⟨hxs, hface⟩
    have ht : ({x} : Finset E) ∈ (SimplicialComplex.geometricLink K s).faces := by
      refine (mem_geometricLink_faces_iff K).mpr ⟨Finset.singleton_nonempty x, ?_, ?_⟩
      · exact Finset.disjoint_left.mpr fun y hy hyx => hxs (Finset.mem_singleton.mp hyx ▸ hy)
      · simpa only [Finset.union_singleton] using hface
    exact (SimplicialComplex.geometricLink K s).convexHull_subset_space ht (by simp)

open Classical in
theorem geometricLink_space_eq_neighbors_of_card_le (G : Geometry.SimplicialComplex ℝ E)
    (hG : ∀ s ∈ G.faces, s.card ≤ 2) (v : E) :
    (SimplicialComplex.geometricLink G {v}).space = {w | w ≠ v ∧ {v, w} ∈ G.faces} := by
  have hbound : ∀ u ∈ G.faces, ({v} : Finset E) ⊆ u → u.card ≤ ({v} : Finset E).card + 1 := by
    intro u hu _
    simpa only [Finset.card_singleton] using hG u hu
  rw [geometricLink_space_eq_coface_vertices_of_card_le G {v} hbound]
  ext w
  change (w ∉ ({v} : Finset E) ∧ insert w {v} ∈ G.faces) ↔ w ≠ v ∧ {v, w} ∈ G.faces
  simp only [Finset.mem_singleton, Finset.pair_comm]

open Classical in
theorem isCombinatorialManifoldWithBoundary_one_iff [FiniteDimensional ℝ E]
    (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces] :
    IsCombinatorialManifoldWithBoundary 1 G ↔ (∀ s ∈ G.faces, s.card ≤ 2) ∧
      ∀ v, {v} ∈ G.faces →
        (∃ a, {w | w ≠ v ∧ {v, w} ∈ G.faces} = {a}) ∨
        ∃ a b, a ≠ b ∧ {w | w ≠ v ∧ {v, w} ∈ G.faces} = {a, b} := by
  constructor
  · intro hG
    have hcard : ∀ s ∈ G.faces, s.card ≤ 2 := fun s hs => hG.card_le G hs
    refine ⟨hcard, fun v hv => ?_⟩
    have hlink : IsPLSphere 0 (SimplicialComplex.geometricLink G {v}).space ∨
        IsPLBall 0 (SimplicialComplex.geometricLink G {v}).space := hG v hv
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard v] at hlink
    exact hlink.symm.imp isPLBall_zero_iff.mp isPLSphere_zero_iff.mp
  · rintro ⟨hcard, hneighbors⟩ v hv
    change IsPLSphere 0 (SimplicialComplex.geometricLink G {v}).space ∨
      IsPLBall 0 (SimplicialComplex.geometricLink G {v}).space
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard v]
    exact ((hneighbors v hv).imp isPLBall_zero_iff.mpr isPLSphere_zero_iff.mpr).symm

open Classical in
theorem exists_weights_zero_of_mem_vectorSpan {s : Finset E} {d : E}
    (hd : d ∈ vectorSpan ℝ (s : Set E)) :
    ∃ c : E → ℝ, ∑ v ∈ s, c v = 0 ∧ ∑ v ∈ s, c v • v = d := by
  have hrange : Set.range ((↑) : s → E) = (s : Set E) := by ext x; simp
  rw [← hrange] at hd
  obtain ⟨t, w, hw, hwd⟩ := (mem_vectorSpan_iff_eq_weightedVSub ℝ).mp hd
  rw [Finset.weightedVSub_eq_linear_combination t hw] at hwd
  let c : E → ℝ := fun v => if hv : v ∈ s then if (⟨v, hv⟩ : s) ∈ t then w ⟨v, hv⟩ else 0 else 0
  have hc : ∀ v : s, c v = if v ∈ t then w v else 0 := by
    intro v
    simp only [c, dite_eq_left v.property, Subtype.coe_eta]
  refine ⟨c, ?_, ?_⟩
  · rw [← Finset.sum_coe_sort s c]
    simp only [hc, Finset.sum_ite_mem, Finset.univ_inter]
    exact hw
  · rw [← Finset.sum_coe_sort s (fun v => c v • v)]
    simp only [hc, ite_smul, zero_smul, Finset.sum_ite_mem, Finset.univ_inter]
    exact hwd.symm

theorem eventually_mem_openSimplex_of_mem_vectorSpan {s : Finset E} {x d : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hd : d ∈ vectorSpan ℝ (s : Set E)) :
    ∀ᶠ t : ℝ in 𝓝 0, x + t • d ∈ Analysis.Convex.openSimplex s := by
  classical
  obtain ⟨α, hαpos, hαsum, hαx⟩ := hx
  obtain ⟨β, hβsum, hβd⟩ := exists_weights_zero_of_mem_vectorSpan hd
  have hopen : IsOpen (⋂ v : s, {t : ℝ | 0 < α v + t * β v}) :=
    isOpen_iInter_of_finite fun _ => isOpen_lt continuous_const (by fun_prop)
  have hzero : (0 : ℝ) ∈ ⋂ v : s, {t : ℝ | 0 < α v + t * β v} := by
    apply mem_iInter.mpr
    intro v
    simpa using hαpos v v.property
  apply Filter.mem_of_superset (hopen.mem_nhds hzero)
  intro t ht
  refine ⟨fun v => α v + t * β v, fun v hv => mem_iInter.mp ht ⟨v, hv⟩, ?_, ?_⟩
  · rw [Finset.sum_add_distrib, ← Finset.mul_sum, hαsum, hβsum, mul_zero, add_zero]
  · simp_rw [add_smul, mul_smul]
    rw [Finset.sum_add_distrib, ← Finset.smul_sum, hαx, hβd]

open Classical in
theorem IsCombinatorialManifoldWithBoundary.codimension_one_cofaces [FiniteDimensional ℝ E]
    {n : ℕ} (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) {s : Finset E} (hs : s ∈ K.faces)
    (hcard : s.card = n + 1) :
    (∃ a, {w | w ∉ s ∧ insert w s ∈ K.faces} = {a}) ∨
      ∃ a b, a ≠ b ∧ {w | w ∉ s ∧ insert w s ∈ K.faces} = {a, b} := by
  have hlink := hK.isPLSphere_or_isPLBall_geometricLink K hs hcard le_rfl
  rw [Nat.sub_self] at hlink
  have hbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
    intro u hu _
    rw [hcard]
    exact hK.card_le K hu
  rw [geometricLink_space_eq_coface_vertices_of_card_le K s hbound] at hlink
  exact hlink.symm.imp isPLBall_zero_iff.mp isPLSphere_zero_iff.mp

open Classical in
theorem IsCombinatorialManifoldWithBoundary.codimension_one_cofaces_of_notMem_boundary
  [FiniteDimensional ℝ E]
    {n : ℕ} (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) {s : Finset E} (hs : s ∈ K.faces)
    (hcard : s.card = n + 1) (hsB : s ∉ (boundaryComplex (n + 1) K).faces) :
    ∃ a b, a ≠ b ∧ {w | w ∉ s ∧ insert w s ∈ K.faces} = {a, b} := by
  have hlink := hK.isPLSphere_or_isPLBall_geometricLink K hs hcard le_rfl
  rw [Nat.sub_self] at hlink
  have hsphere : IsPLSphere 0 (SimplicialComplex.geometricLink K s).space := by
    rcases hlink with h | h
    · exact h
    · apply False.elim
      apply hsB
      apply (hK.mem_boundaryComplex_faces_iff K).mpr
      refine ⟨hs, hcard.le, ?_⟩
      simpa only [hcard, Nat.sub_self] using h
  have hbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
    intro u hu _
    rw [hcard]
    exact hK.card_le K hu
  rw [geometricLink_space_eq_coface_vertices_of_card_le K s hbound] at hsphere
  exact isPLSphere_zero_iff.mp hsphere

open Classical in
theorem eventually_mem_openSimplex_insert_of_mem_vectorSpan {s : Finset E} {x d w : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hd : d ∈ vectorSpan ℝ (s : Set E)) (hw : w ∉ s) :
    ∀ᶠ t : ℝ in 𝓝 0, 0 < t → x + t • (w - x + d) ∈ Analysis.Convex.openSimplex (insert w s) := by
  obtain ⟨α, hαpos, hαsum, hαx⟩ := hx
  obtain ⟨β, hβsum, hβd⟩ := exists_weights_zero_of_mem_vectorSpan hd
  have hopen : IsOpen (⋂ v : s, {t : ℝ | 0 < α v + t * (β v - α v)}) :=
    isOpen_iInter_of_finite fun _ => isOpen_lt continuous_const (by fun_prop)
  have hzero : (0 : ℝ) ∈ ⋂ v : s, {t : ℝ | 0 < α v + t * (β v - α v)} := by
    apply mem_iInter.mpr
    intro v
    simpa using hαpos v v.property
  apply Filter.mem_of_superset (hopen.mem_nhds hzero)
  intro t ht htpos
  let c : E → ℝ := fun v => if v = w then t else α v + t * (β v - α v)
  have hcw : c w = t := ite_eq_left rfl
  have hcs : ∀ v ∈ s, c v = α v + t * (β v - α v) :=
    fun v hv => ite_eq_right (ne_of_mem_of_not_mem hv hw)
  refine ⟨c, ?_, ?_, ?_⟩
  · intro v hv
    rcases Finset.mem_insert.mp hv with rfl | hv
    · rw [hcw]
      exact htpos
    · rw [hcs v hv]
      exact mem_iInter.mp ht ⟨v, hv⟩
  · rw [Finset.sum_insert hw, hcw, Finset.sum_congr rfl hcs, Finset.sum_add_distrib,
      ← Finset.mul_sum, Finset.sum_sub_distrib, hαsum, hβsum]
    ring
  · rw [Finset.sum_insert hw, hcw,
      Finset.sum_congr rfl (fun v hv => by rw [hcs v hv])]
    simp_rw [add_smul, mul_smul, sub_smul]
    rw [Finset.sum_add_distrib, ← Finset.smul_sum, Finset.sum_sub_distrib, hαx, hβd]
    module

open Classical in
theorem exists_direction_into_simplex_of_transverse_submodule {s : Finset E} {x w : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hw : w ∉ affineSpan ℝ (s : Set E)) (V : Submodule ℝ E)
    (htrans : vectorSpan ℝ (s : Set E) ⊔ V = ⊤) :
    ∃ d ∈ V, d ≠ 0 ∧ w - x - d ∈ vectorSpan ℝ (s : Set E) ∧
      ∀ᶠ t : ℝ in 𝓝 0, 0 < t → x + t • d ∈ Analysis.Convex.openSimplex (insert w s) := by
  have hmem : w - x ∈ vectorSpan ℝ (s : Set E) ⊔ V := htrans ▸ Submodule.mem_top
  obtain ⟨u, hu, d, hd, hud⟩ := Submodule.mem_sup.mp hmem
  have hdne : d ≠ 0 := by
    intro hd0
    rw [hd0, add_zero] at hud
    have hdir : w - x ∈ (affineSpan ℝ (s : Set E)).direction := by
      rw [direction_affineSpan, ← hud]
      exact hu
    have hxp : x ∈ affineSpan ℝ (s : Set E) :=
      convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s hx)
    have hwspan := AffineSubspace.vadd_mem_of_mem_direction hdir hxp
    apply hw
    simpa only [vadd_eq_add, sub_add_cancel] using hwspan
  have hws : w ∉ s := fun h => hw (mem_affineSpan ℝ (Finset.mem_coe.mpr h))
  have heq : w - x + -u = d := by rw [← hud]; abel
  have hray := eventually_mem_openSimplex_insert_of_mem_vectorSpan hx
    (Submodule.neg_mem _ hu) hws
  rw [heq] at hray
  have hproj : w - x - d ∈ vectorSpan ℝ (s : Set E) := by
    rw [← hud, add_sub_cancel_right]
    exact hu
  exact ⟨d, hd, hdne, hproj, hray⟩

open Classical in
theorem exists_ray_into_transverse_face {s t : Finset E} {x w a : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hy : x + a ∈ Analysis.Convex.openSimplex t)
    (hw : w ∉ affineSpan ℝ (s : Set E))
    (htrans : vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤) :
    ∃ d, d ≠ 0 ∧ ∀ᶠ r : ℝ in 𝓝 0, 0 < r →
      x + r • d ∈ Analysis.Convex.openSimplex (insert w s) ∧ x + a + r • d ∈ Analysis.Convex.openSimplex t := by
  obtain ⟨d, hd, hdne, _, hs⟩ :=
    exists_direction_into_simplex_of_transverse_submodule hx hw (vectorSpan ℝ (t : Set E)) htrans
  have ht := eventually_mem_openSimplex_of_mem_vectorSpan hy hd
  refine ⟨d, hdne, ?_⟩
  filter_upwards [hs, ht] with r hrs hrt
  exact fun hr => ⟨hrs hr, hrt⟩

open Classical in
theorem exists_ray_mem_geometricLink_space_of_eventually (G : Geometry.SimplicialComplex ℝ E)
    [Finite G.faces] {x d : E} (hx : {x} ∈ G.faces) (hd : d ≠ 0)
    (hG : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • d ∈ G.space) :
    ∃ c : ℝ, 0 < c ∧ x + c • d ∈ (SimplicialComplex.geometricLink G {x}).space := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hG
  let y := x + (ε / 2) • d
  have hy : y ≠ x := by
    intro h
    have hzero : (ε / 2) • d = 0 := by
      have heq : x + (ε / 2) • d = x + 0 := h.trans (add_zero x).symm
      exact add_left_cancel heq
    exact hd ((smul_eq_zero.mp hzero).resolve_left (by positivity))
  have hseg : ∀ t : ℝ, 0 < t → t ≤ 1 → x + t • (y - x) ∈ G.space := by
    intro t ht ht1
    have hpos : 0 < t * (ε / 2) := mul_pos ht (by positivity)
    have hlt : t * (ε / 2) < ε := by nlinarith
    have hmem : t * (ε / 2) ∈ ball (0 : ℝ) ε := by
      simpa only [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos hpos] using hlt
    have h := hball hmem hpos
    have heq : x + t • (y - x) = x + (t * (ε / 2)) • d := by
      dsimp [y]
      rw [add_sub_cancel_left, smul_smul]
    rwa [heq]
  obtain ⟨c, hc, hclink⟩ := exists_ray_mem_geometricLink_space G hx hseg hy
  refine ⟨c * (ε / 2), mul_pos hc (by positivity), ?_⟩
  simpa only [y, add_sub_cancel_left, smul_smul] using hclink

open Classical in
theorem exists_neighbor_on_ray_of_eventually (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces]
    (hcard : ∀ s ∈ G.faces, s.card ≤ 2) {x d : E} (hx : {x} ∈ G.faces) (hd : d ≠ 0)
    (hG : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • d ∈ G.space) :
    ∃ c : ℝ, 0 < c ∧ x + c • d ≠ x ∧ {x, x + c • d} ∈ G.faces := by
  obtain ⟨c, hc, hclink⟩ := exists_ray_mem_geometricLink_space_of_eventually G hx hd hG
  rw [geometricLink_space_eq_neighbors_of_card_le G hcard x] at hclink
  exact ⟨c, hc, hclink⟩

open Classical in
theorem exists_pos_smul_sub_eq_of_mem_transverse_cone {s : Finset E} {x w y z : E}
    (hx : x ∈ convexHull ℝ (s : Set E))
    (hy : y ∈ convexHull ℝ ((insert w s : Finset E) : Set E))
    (hz : z ∈ convexHull ℝ ((insert w s : Finset E) : Set E)) (hyx : y ≠ x) (hzx : z ≠ x)
    (V : Submodule ℝ E) (hyV : y - x ∈ V) (hzV : z - x ∈ V)
    (hdis : Disjoint (vectorSpan ℝ (s : Set E)) V) :
    ∃ c : ℝ, 0 < c ∧ y - x = c • (z - x) := by
  have hnot : ∀ q, q - x ∈ V → q ≠ x → q ∉ convexHull ℝ (s : Set E) := by
    intro q hqV hqx hq
    have hdir : q - x ∈ vectorSpan ℝ (s : Set E) := by
      simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
        (convexHull_subset_affineSpan _ hq) (convexHull_subset_affineSpan _ hx)
    exact hqx (sub_eq_zero.mp (Submodule.disjoint_def.mp hdis _ hdir hqV))
  have hw : w ∉ s := by
    intro hws
    rw [Finset.insert_eq_of_mem hws] at hy
    exact hnot y hyV hyx hy
  have hcombo : ∀ q ∈ convexHull ℝ ((insert w s : Finset E) : Set E), q - x ∈ V → q ≠ x →
      ∃ p ∈ convexHull ℝ (s : Set E), ∃ c : ℝ, 0 < c ∧
        q - x = c • (w - x) + (1 - c) • (p - x) := by
    intro q hq hqV hqx
    rcases exists_combo_of_mem_convexHull_insert hw hq with rfl | ⟨p, hp, c, hc, hc1, hqc⟩
    · exact ⟨x, hx, 1, one_pos, by simp⟩
    · have hclt : c < 1 := lt_of_le_of_ne hc1 (by
        intro hcEq
        rw [hcEq, one_smul, add_sub_cancel] at hqc
        exact hnot q hqV hqx (hqc ▸ hp))
      refine ⟨p, hp, 1 - c, by linarith, ?_⟩
      rw [hqc]
      module
  obtain ⟨p, hp, α, hα, hyp⟩ := hcombo y hy hyV hyx
  obtain ⟨q, hq, β, hβ, hzq⟩ := hcombo z hz hzV hzx
  have hpdir : p - x ∈ vectorSpan ℝ (s : Set E) := by
    simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
      (convexHull_subset_affineSpan _ hp) (convexHull_subset_affineSpan _ hx)
  have hqdir : q - x ∈ vectorSpan ℝ (s : Set E) := by
    simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
      (convexHull_subset_affineSpan _ hq) (convexHull_subset_affineSpan _ hx)
  have heq : β • (y - x) - α • (z - x) =
      (β * (1 - α)) • (p - x) - (α * (1 - β)) • (q - x) := by
    rw [hyp, hzq]
    module
  have hdir : β • (y - x) - α • (z - x) ∈ vectorSpan ℝ (s : Set E) := by
    rw [heq]
    exact Submodule.sub_mem _ (Submodule.smul_mem _ _ hpdir) (Submodule.smul_mem _ _ hqdir)
  have hV : β • (y - x) - α • (z - x) ∈ V :=
    Submodule.sub_mem _ (Submodule.smul_mem _ _ hyV) (Submodule.smul_mem _ _ hzV)
  have hzero : β • (y - x) = α • (z - x) :=
    sub_eq_zero.mp (Submodule.disjoint_def.mp hdis _ hdir hV)
  refine ⟨α / β, div_pos hα hβ, ?_⟩
  calc y - x = β⁻¹ • (β • (y - x)) := by rw [smul_smul, inv_mul_cancel₀ hβ.ne', one_smul]
    _ = β⁻¹ • (α • (z - x)) := by rw [hzero]
    _ = (α / β) • (z - x) := by rw [smul_smul, div_eq_inv_mul]

open Classical in
theorem notMem_affineSpan_of_affineIndependent_insert {s : Finset E} {w : E} (hw : w ∉ s)
    (hs : AffineIndependent ℝ ((↑) : ↥(insert w s : Finset E) → E)) :
    w ∉ affineSpan ℝ (s : Set E) := by
  let I : Set ↥(insert w s : Finset E) := {v | (v : E) ∈ s}
  have himage : ((↑) : ↥(insert w s : Finset E) → E) '' I = (s : Set E) := by
    ext y
    constructor
    · rintro ⟨v, hv, rfl⟩
      exact hv
    · intro hy
      exact ⟨⟨y, Finset.mem_insert_of_mem hy⟩, hy, rfl⟩
  have hiff := hs.mem_affineSpan_iff (⟨w, Finset.mem_insert_self _ _⟩ : ↥(insert w s : Finset E)) I
  rw [himage] at hiff
  exact fun h => hw (hiff.mp h)

open Classical in
theorem exists_neighbor_mem_convexHull_of_eventually (K G : Geometry.SimplicialComplex ℝ E)
    [Finite G.faces] (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E))
    {s : Finset E} (hs : s ∈ K.faces)
    (hmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card) {x d : E}
    (hx : {x} ∈ G.faces) (hd : d ≠ 0)
    (hray : ∀ᶠ r : ℝ in 𝓝 0, 0 < r →
      x + r • d ∈ G.space ∧ x + r • d ∈ Analysis.Convex.openSimplex s) :
    ∃ y, y ≠ x ∧ {x, y} ∈ G.faces ∧ y ∈ convexHull ℝ (s : Set E) := by
  have hrayG : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • d ∈ G.space := by
    filter_upwards [hray] with r hr
    exact fun hpos => (hr hpos).1
  obtain ⟨c, hc, hyx, hyface⟩ := exists_neighbor_on_ray_of_eventually G hcard hx hd hrayG
  obtain ⟨u, hu, hsub⟩ := hcarrier _ hyface
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hray
  let r : ℝ := min (ε / 2) (c / 2)
  have hr : 0 < r := lt_min (by positivity) (by positivity)
  have hrε : r < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hrc : r ≤ c := le_trans (min_le_right _ _) (by linarith)
  have hmem : r ∈ ball (0 : ℝ) ε := by
    simpa only [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos hr] using hrε
  have hqs : x + r • d ∈ Analysis.Convex.openSimplex s := (hball hmem hr).2
  have hqedge : x + r • d ∈ convexHull ℝ (({x, x + c • d} : Finset E) : Set E) := by
    rw [Finset.coe_pair, convexHull_pair, segment_eq_image]
    refine ⟨r / c, ⟨div_nonneg hr.le hc.le, (div_le_one hc).mpr hrc⟩, ?_⟩
    change (1 - r / c) • x + (r / c) • (x + c • d) = x + r • d
    rw [← add_smul_sub_eq_combo, add_sub_cancel_left, smul_smul, div_mul_cancel₀ _ hc.ne']
  have hsu := face_subset_of_mem_openSimplex_of_mem_convexHull K hs hu hqs (hsub hqedge)
  have hueq : u = s := (Finset.eq_of_subset_of_card_le hsu (hmax u hu hsu)).symm
  refine ⟨x + c • d, hyx, hyface, ?_⟩
  rw [← hueq]
  exact hsub (subset_convexHull ℝ _ (by simp))

open Classical in
theorem existsUnique_neighbor_mem_transverse_coface (K L G : Geometry.SimplicialComplex ℝ E)
    [Finite G.faces] (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (ht : t ∈ L.faces)
    (hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card) {x w : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hw : w ∉ s) (hws : insert w s ∈ K.faces)
    (htrans : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))) :
    ∃! y, y ≠ x ∧ {x, y} ∈ G.faces ∧
      y ∈ convexHull ℝ ((insert w s : Finset E) : Set E) := by
  have hwspan := notMem_affineSpan_of_affineIndependent_insert hw (K.indep hws)
  have hxt0 : x + 0 ∈ Analysis.Convex.openSimplex t := by simpa only [add_zero] using hxt
  obtain ⟨d, hd, hray⟩ := exists_ray_into_transverse_face hx hxt0 hwspan htrans.sup_eq_top
  have hcoface : ∀ u ∈ K.faces, insert w s ⊆ u → u.card ≤ (insert w s).card := by
    intro u hu hsub
    rw [Finset.card_insert_of_notMem hw]
    exact hsbound u hu (Finset.subset_insert _ _ |>.trans hsub)
  have hrayG : ∀ᶠ r : ℝ in 𝓝 0, 0 < r →
      x + r • d ∈ G.space ∧ x + r • d ∈ Analysis.Convex.openSimplex (insert w s) := by
    filter_upwards [hray] with r hr hpos
    have h := hr hpos
    have hLt : x + r • d ∈ Analysis.Convex.openSimplex t := by simpa only [add_zero] using h.2
    refine ⟨?_, h.1⟩
    rw [hspace]
    exact ⟨K.convexHull_subset_space hws (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ h.1),
      L.convexHull_subset_space ht (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hLt)⟩
  have hcarrierK : ∀ u ∈ G.faces, ∃ v ∈ K.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) := by
    intro u hu
    obtain ⟨v, hv, z, _, hsub⟩ := hcarrier u hu
    exact ⟨v, hv, fun q hq => (hsub hq).1⟩
  obtain ⟨y, hyx, hyface, hyws⟩ := exists_neighbor_mem_convexHull_of_eventually K G hcard
    hcarrierK hws hcoface hxG hd hrayG
  have hdir : ∀ q, {x, q} ∈ G.faces → q - x ∈ vectorSpan ℝ (t : Set E) := by
    intro q hq
    obtain ⟨u, _, v, hv, hsub⟩ := hcarrier _ hq
    have hxv : x ∈ convexHull ℝ (v : Set E) := (hsub (subset_convexHull ℝ _ (by simp))).2
    have htv := face_subset_of_mem_openSimplex_of_mem_convexHull L ht hv hxt hxv
    have hvt : v = t := (Finset.eq_of_subset_of_card_le htv (htmax v hv htv)).symm
    have hqv : q ∈ convexHull ℝ (v : Set E) := (hsub (subset_convexHull ℝ _ (by simp))).2
    rw [hvt] at hqv
    simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
      (convexHull_subset_affineSpan _ hqv)
      (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt))
  refine ⟨y, ⟨hyx, hyface, hyws⟩, ?_⟩
  rintro z ⟨hzx, hzface, hzws⟩
  obtain ⟨c, hc, heq⟩ := exists_pos_smul_sub_eq_of_mem_transverse_cone
    (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hx) hzws hyws hzx hyx (vectorSpan ℝ (t : Set E))
    (hdir z hzface) (hdir y hyface) htrans.disjoint
  have hylink : y ∈ (SimplicialComplex.geometricLink G {x}).space := by
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard x]
    exact ⟨hyx, hyface⟩
  have hzlink : z ∈ (SimplicialComplex.geometricLink G {x}).space := by
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard x]
    exact ⟨hzx, hzface⟩
  apply isRadiallyInjective_geometricLink G y hylink z hzlink c hc
  calc
    z = x + (z - x) := by abel
    _ = x + c • (y - x) := by rw [heq]

open Classical in
theorem existsUnique_transverse_coface_of_neighbor (K L G : Geometry.SimplicialComplex ℝ E)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card) {x y : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hyx : y ≠ x)
    (hyface : {x, y} ∈ G.faces)
    (htrans : Disjoint (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))) :
    ∃! w, w ∉ s ∧ insert w s ∈ K.faces ∧
      y ∈ convexHull ℝ ((insert w s : Finset E) : Set E) := by
  obtain ⟨u, hu, v, hv, hsub⟩ := hcarrier _ hyface
  have hxuv := hsub (subset_convexHull ℝ _ (show x ∈ (({x, y} : Finset E) : Set E) by simp))
  have hyuv := hsub (subset_convexHull ℝ _ (show y ∈ (({x, y} : Finset E) : Set E) by simp))
  have htv := face_subset_of_mem_openSimplex_of_mem_convexHull L ht hv hxt hxuv.2
  have hvt : v = t := (Finset.eq_of_subset_of_card_le htv (htmax v hv htv)).symm
  have hyt : y ∈ convexHull ℝ (t : Set E) := hvt ▸ hyuv.2
  have hyV : y - x ∈ vectorSpan ℝ (t : Set E) := by
    simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
      (convexHull_subset_affineSpan _ hyt)
      (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt))
  have hynot : y ∉ convexHull ℝ (s : Set E) := by
    intro hys
    have hyS : y - x ∈ vectorSpan ℝ (s : Set E) := by
      simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
        (convexHull_subset_affineSpan _ hys)
        (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hx))
    exact hyx (sub_eq_zero.mp (Submodule.disjoint_def.mp htrans _ hyS hyV))
  have hsu := face_subset_of_mem_openSimplex_of_mem_convexHull K hs hu hx hxuv.1
  have hlt : s.card < u.card := Finset.card_lt_card
    (Finset.ssubset_iff_subset_ne.mpr ⟨hsu, fun h => hynot (h.symm ▸ hyuv.1)⟩)
  have hbound := hsbound u hu hsu
  have hcard : s.card + 1 = u.card := by omega
  obtain ⟨w, hw, hwu⟩ := Finset.exists_eq_insert_iff.mpr ⟨hsu, hcard⟩
  have hws : insert w s ∈ K.faces := hwu.symm ▸ hu
  have hyw : y ∈ convexHull ℝ ((insert w s : Finset E) : Set E) := hwu.symm ▸ hyuv.1
  refine ⟨w, ⟨hw, hws, hyw⟩, ?_⟩
  rintro z ⟨_, hzs, hyz⟩
  by_contra hzw
  have hinter : (insert z s ∩ insert w s : Finset E) = s := by
    ext q
    simp only [Finset.mem_inter, Finset.mem_insert]
    constructor
    · rintro ⟨rfl | hqs, hqw | hqs⟩
      · exact (hzw hqw).elim
      · exact hqs
      · exact hqs
      · exact hqs
    · exact fun hqs => ⟨Or.inr hqs, Or.inr hqs⟩
  have hys := K.inter_subset_convexHull hzs hws ⟨hyz, hyw⟩
  rw [← Finset.coe_inter, hinter] at hys
  exact hynot hys

open Classical in
theorem neighbors_eq_pair_of_transverse_cofaces
    (K L G : Geometry.SimplicialComplex ℝ E) [Finite G.faces]
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2) (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (htrans : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E)))
    {a b : E} (hab : a ≠ b) (habset : {w | w ∉ s ∧ insert w s ∈ K.faces} = {a, b}) :
    ∃ y z, y ≠ z ∧ {q | q ≠ x ∧ {x, q} ∈ G.faces} = {y, z} := by
  have hforward := fun w hw hws => existsUnique_neighbor_mem_transverse_coface K L G
    hcard hspace hcarrier ht hsbound htmax hx hxt hxG (w := w) hw hws htrans
  have hreverse := fun y hyx hyface => existsUnique_transverse_coface_of_neighbor K L G
    hcarrier hs ht hsbound htmax hx hxt (y := y) hyx hyface htrans.disjoint
  have hac : a ∉ s ∧ insert a s ∈ K.faces := by
    change a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces}
    rw [habset]
    exact Set.mem_insert a _
  have hbc : b ∉ s ∧ insert b s ∈ K.faces := by
    change b ∈ {w | w ∉ s ∧ insert w s ∈ K.faces}
    rw [habset]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, or_true]
  obtain ⟨y, hy, hyuniq⟩ := hforward a hac.1 hac.2
  obtain ⟨z, hz, hzuniq⟩ := hforward b hbc.1 hbc.2
  have hyz : y ≠ z := by
    intro heq
    obtain ⟨w, _, hwuniq⟩ := hreverse y hy.1 hy.2.1
    have hya := hwuniq a ⟨hac.1, hac.2, hy.2.2⟩
    have hyb := hwuniq b ⟨hbc.1, hbc.2, heq.symm ▸ hz.2.2⟩
    exact hab (hya.trans hyb.symm)
  refine ⟨y, z, hyz, ?_⟩
  ext q
  change (q ≠ x ∧ {x, q} ∈ G.faces) ↔ q = y ∨ q = z
  constructor
  · rintro ⟨hqx, hqface⟩
    obtain ⟨w, hw, _⟩ := hreverse q hqx hqface
    have hwm : w ∈ {v | v ∉ s ∧ insert v s ∈ K.faces} := ⟨hw.1, hw.2.1⟩
    rw [habset] at hwm
    rcases hwm with rfl | hwb
    · exact Or.inl (hyuniq q ⟨hqx, hqface, hw.2.2⟩)
    · have hwb' : w = b := hwb
      subst w
      exact Or.inr (hzuniq q ⟨hqx, hqface, hw.2.2⟩)
  · rintro (rfl | rfl)
    · exact ⟨hy.1, hy.2.1⟩
    · exact ⟨hz.1, hz.2.1⟩

open Classical in
theorem neighbors_singleton_or_pair_of_transverse_codimension_one [FiniteDimensional ℝ E]
    (K L G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite G.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K)
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2) (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces) (hscard : s.card = n + 1)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (htrans : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))) :
    (∃ a, {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a}) ∨
      ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  have hsbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
    intro u hu _
    rw [hscard]
    exact hK.card_le K hu
  have hforward := fun w hw hws => existsUnique_neighbor_mem_transverse_coface K L G
    hcard hspace hcarrier ht hsbound htmax hx hxt hxG (w := w) hw hws htrans
  have hreverse := fun y hyx hyface => existsUnique_transverse_coface_of_neighbor K L G
    hcarrier hs ht hsbound htmax hx hxt (y := y) hyx hyface htrans.disjoint
  rcases hK.codimension_one_cofaces K hs hscard with ⟨a, ha⟩ | ⟨a, b, hab, habset⟩
  · have hac : a ∉ s ∧ insert a s ∈ K.faces := by
      change a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces}
      rw [ha]
      exact Set.mem_singleton a
    obtain ⟨y, hy, huniq⟩ := hforward a hac.1 hac.2
    left
    refine ⟨y, ?_⟩
    ext z
    change (z ≠ x ∧ {x, z} ∈ G.faces) ↔ z = y
    constructor
    · rintro ⟨hzx, hzface⟩
      obtain ⟨w, hw, _⟩ := hreverse z hzx hzface
      have hwa : w = a := by
        have hwm : w ∈ {v | v ∉ s ∧ insert v s ∈ K.faces} := ⟨hw.1, hw.2.1⟩
        rw [ha] at hwm
        exact hwm
      subst w
      exact huniq z ⟨hzx, hzface, hw.2.2⟩
    · rintro rfl
      exact ⟨hy.1, hy.2.1⟩
  · exact Or.inr (neighbors_eq_pair_of_transverse_cofaces K L G hcard hspace hcarrier
      hs ht hsbound htmax hx hxt hxG htrans hab habset)

open Classical in
theorem neighbors_eq_pair_of_direction (G : Geometry.SimplicialComplex ℝ E) [Finite G.faces]
    (hcard : ∀ u ∈ G.faces, u.card ≤ 2) {x d : E} (hx : {x} ∈ G.faces) (hd : d ≠ 0)
    (hpos : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • d ∈ G.space)
    (hneg : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • (-d) ∈ G.space)
    (hdir : ∀ q, {x, q} ∈ G.faces → ∃ c : ℝ, c • d = q - x) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  obtain ⟨a, ha, hyx, hyface⟩ := exists_neighbor_on_ray_of_eventually G hcard hx hd hpos
  obtain ⟨b, hb, hzx, hzface⟩ := exists_neighbor_on_ray_of_eventually G hcard hx (neg_ne_zero.mpr
    hd) hneg
  let y := x + a • d
  let z := x + b • (-d)
  have hyz : y ≠ z := by
    intro heq
    have hsmul : a • d = b • (-d) := add_left_cancel heq
    rw [smul_neg] at hsmul
    have hzero : (a + b) • d = 0 := by rw [add_smul, hsmul, neg_add_cancel]
    have hab := (smul_eq_zero.mp hzero).resolve_right hd
    linarith
  have hlink : ∀ q, q ≠ x → {x, q} ∈ G.faces →
      q ∈ (SimplicialComplex.geometricLink G {x}).space := by
    intro q hqx hqface
    rw [geometricLink_space_eq_neighbors_of_card_le G hcard x]
    exact ⟨hqx, hqface⟩
  refine ⟨y, z, hyz, ?_⟩
  ext q
  change (q ≠ x ∧ {x, q} ∈ G.faces) ↔ q = y ∨ q = z
  constructor
  · rintro ⟨hqx, hqface⟩
    obtain ⟨c, hc⟩ := hdir q hqface
    have hcne : c ≠ 0 := by
      intro hc0
      rw [hc0, zero_smul] at hc
      exact hqx (sub_eq_zero.mp hc.symm)
    rcases lt_or_gt_of_ne hcne with hcneg | hcpos
    · right
      apply isRadiallyInjective_geometricLink G z (hlink z hzx hzface) q (hlink q hqx hqface)
        (-c / b) (div_pos (neg_pos.mpr hcneg) hb)
      change q = x + (-c / b) • (x + b • (-d) - x)
      rw [add_sub_cancel_left, smul_smul, div_mul_cancel₀ _ hb.ne', neg_smul_neg, hc,
        add_sub_cancel]
    · left
      apply isRadiallyInjective_geometricLink G y (hlink y hyx hyface) q (hlink q hqx hqface)
        (c / a) (div_pos hcpos ha)
      change q = x + (c / a) • (x + a • d - x)
      rw [add_sub_cancel_left, smul_smul, div_mul_cancel₀ _ ha.ne', hc, add_sub_cancel]
  · rintro (rfl | rfl)
    · exact ⟨hyx, hyface⟩
    · exact ⟨hzx, hzface⟩

open Classical in
theorem neighbors_eq_pair_of_finrank_inter_eq_one (K L G : Geometry.SimplicialComplex ℝ E)
    [Finite G.faces] (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces)
    (hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card)
    (htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card) {x : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hdim : Module.finrank ℝ
      (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 1) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  let V : Submodule ℝ E := vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E)
  obtain ⟨B⟩ := (finrank_eq_one_iff (K := ℝ) (V := V) (Fin 1)).mp hdim
  let d : E := B 0
  have hdV : d ∈ V := (B 0).property
  have hd : d ≠ 0 := fun h => B.ne_zero 0 (Subtype.ext h)
  have hmultiple : ∀ q ∈ V, ∃ c : ℝ, c • d = q := by
    intro q hq
    obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_ne_zero' (B 0) (B.ne_zero 0)).mp hdim ⟨q, hq⟩
    exact ⟨c, congrArg Subtype.val hc⟩
  have hray : ∀ q ∈ V, ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • q ∈ G.space := by
    intro q hq
    have hrs := eventually_mem_openSimplex_of_mem_vectorSpan hx hq.1
    have hrt := eventually_mem_openSimplex_of_mem_vectorSpan hxt hq.2
    filter_upwards [hrs, hrt] with r hrs hrt
    intro _
    rw [hspace]
    exact ⟨K.convexHull_subset_space hs (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hrs),
      L.convexHull_subset_space ht (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hrt)⟩
  have hdir : ∀ q, {x, q} ∈ G.faces → q - x ∈ V := by
    intro q hq
    obtain ⟨u, hu, v, hv, hsub⟩ := hcarrier _ hq
    have hxuv := hsub (subset_convexHull ℝ _ (show x ∈ (({x, q} : Finset E) : Set E) by simp))
    have hquv := hsub (subset_convexHull ℝ _ (show q ∈ (({x, q} : Finset E) : Set E) by simp))
    have hsu := face_subset_of_mem_openSimplex_of_mem_convexHull K hs hu hx hxuv.1
    have htv := face_subset_of_mem_openSimplex_of_mem_convexHull L ht hv hxt hxuv.2
    have hus : u = s := (Finset.eq_of_subset_of_card_le hsu (hsmax u hu hsu)).symm
    have hvt : v = t := (Finset.eq_of_subset_of_card_le htv (htmax v hv htv)).symm
    rw [hus, hvt] at hquv
    constructor
    · change q - x ∈ vectorSpan ℝ (s : Set E)
      simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
        (convexHull_subset_affineSpan _ hquv.1)
        (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hx))
    · change q - x ∈ vectorSpan ℝ (t : Set E)
      simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
        (convexHull_subset_affineSpan _ hquv.2)
        (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt))
  exact neighbors_eq_pair_of_direction G hcard hxG hd (hray d hdV)
    (hray (-d) (V.neg_mem hdV)) (fun q hq => hmultiple (q - x) (hdir q hq))

open Classical in
theorem neighbors_singleton_or_pair_of_transverse_face [FiniteDimensional ℝ E]
    (K L G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces] [Finite G.faces]
    {m n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (m + 1) K)
    (hL : IsCombinatorialManifoldWithBoundary (n + 1) L)
    (hdimE : Module.finrank ℝ E = m + n + 1) (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces) {x : E}
    (hxs : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hst : vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤) :
    (∃ a, {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a}) ∨
      ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  have hfaceRank : ∀ (P : Geometry.SimplicialComplex ℝ E) (u : Finset E), u ∈ P.faces →
      Module.finrank ℝ (vectorSpan ℝ (u : Set E)) + 1 = u.card := by
    intro P u hu
    obtain ⟨v, hv⟩ := P.nonempty_of_mem_faces hu
    have : Nonempty u := ⟨⟨v, hv⟩⟩
    have hrange : Set.range ((↑) : u → E) = (u : Set E) := by ext q; simp
    have h := (P.indep hu).finrank_vectorSpan_add_one
    change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : u → E))) + 1 = Fintype.card u at h
    rw [hrange] at h
    simpa only [Fintype.card_coe] using h
  have hsRank := hfaceRank K s hs
  have htRank := hfaceRank L t ht
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq
    (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))
  rw [hst] at hdim
  have hdim' : Module.finrank ℝ E +
      Module.finrank ℝ (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) =
        Module.finrank ℝ (vectorSpan ℝ (s : Set E)) +
          Module.finrank ℝ (vectorSpan ℝ (t : Set E)) := by simpa using hdim
  have hsbound := hK.card_le K hs
  have htbound := hL.card_le L ht
  have hcases : (s.card = m + 1 ∧ t.card = n + 2) ∨
      (s.card = m + 2 ∧ t.card = n + 1) ∨ (s.card = m + 2 ∧ t.card = n + 2) := by omega
  rcases hcases with ⟨hsc, htc⟩ | ⟨hsc, htc⟩ | ⟨hsc, htc⟩
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 0 := by omega
    have hcompl : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E)) :=
      IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst
    have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card := by
      intro u hu _
      rw [htc]
      exact hL.card_le L hu
    exact neighbors_singleton_or_pair_of_transverse_codimension_one K L G hK hcard hspace
      hcarrier hs ht hsc htmax hxs hxt hxG hcompl
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 0 := by omega
    have hcompl : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E)) :=
      IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    have hspace' : G.space = L.space ∩ K.space := hspace.trans (Set.inter_comm _ _)
    have hcarrier' : ∀ u ∈ G.faces, ∃ v ∈ L.faces, ∃ z ∈ K.faces,
        convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E) := by
      intro u hu
      obtain ⟨v, hv, z, hz, hsub⟩ := hcarrier u hu
      exact ⟨z, hz, v, hv, fun q hq => (hsub hq).symm⟩
    exact neighbors_singleton_or_pair_of_transverse_codimension_one L K G hL hcard hspace'
      hcarrier' ht hs htc hsmax hxt hxs hxG hcompl.symm
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 1 := by omega
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card := by
      intro u hu _
      rw [htc]
      exact hL.card_le L hu
    exact Or.inr (neighbors_eq_pair_of_finrank_inter_eq_one K L G hcard hspace hcarrier
      hs ht hsmax htmax hxs hxt hxG hinf)

open Classical in
theorem neighbors_eq_pair_of_transverse_face [FiniteDimensional ℝ E]
    (K L G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces] [Finite G.faces]
    {m n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (m + 1) K)
    (hL : IsCombinatorialManifoldWithBoundary (n + 1) L)
    (hdimE : Module.finrank ℝ E = m + n + 1) (hcard : ∀ u ∈ G.faces, u.card ≤ 2)
    (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ L.faces) {x : E}
    (hxs : x ∈ Analysis.Convex.openSimplex s) (hxt : x ∈ Analysis.Convex.openSimplex t) (hxG : {x} ∈ G.faces)
    (hst : vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤)
    (hxK : x ∉ (boundaryComplex (m + 1) K).space) (hxL : x ∉ (boundaryComplex (n + 1) L).space) :
    ∃ a b, a ≠ b ∧ {y | y ≠ x ∧ {x, y} ∈ G.faces} = {a, b} := by
  have hfaceRank : ∀ (P : Geometry.SimplicialComplex ℝ E) (u : Finset E), u ∈ P.faces →
      Module.finrank ℝ (vectorSpan ℝ (u : Set E)) + 1 = u.card := by
    intro P u hu
    obtain ⟨v, hv⟩ := P.nonempty_of_mem_faces hu
    have : Nonempty u := ⟨⟨v, hv⟩⟩
    have hrange : Set.range ((↑) : u → E) = (u : Set E) := by ext q; simp
    have h := (P.indep hu).finrank_vectorSpan_add_one
    change Module.finrank ℝ (vectorSpan ℝ (Set.range ((↑) : u → E))) + 1 = Fintype.card u at h
    rw [hrange] at h
    simpa only [Fintype.card_coe] using h
  have hsRank := hfaceRank K s hs
  have htRank := hfaceRank L t ht
  have hdim := Submodule.finrank_sup_add_finrank_inf_eq
    (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E))
  rw [hst] at hdim
  have hdim' : Module.finrank ℝ E +
      Module.finrank ℝ (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) =
        Module.finrank ℝ (vectorSpan ℝ (s : Set E)) +
          Module.finrank ℝ (vectorSpan ℝ (t : Set E)) := by simpa using hdim
  have hsbound := hK.card_le K hs
  have htbound := hL.card_le L ht
  have hcases : (s.card = m + 1 ∧ t.card = n + 2) ∨
      (s.card = m + 2 ∧ t.card = n + 1) ∨ (s.card = m + 2 ∧ t.card = n + 2) := by omega
  rcases hcases with ⟨hsc, htc⟩ | ⟨hsc, htc⟩ | ⟨hsc, htc⟩
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 0 := by omega
    have hcompl : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E)) :=
      IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst
    have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card := by
      intro u hu _
      rw [htc]
      exact hL.card_le L hu
    have hsB : s ∉ (boundaryComplex (m + 1) K).faces := fun h =>
      hxK ((boundaryComplex (m + 1) K).convexHull_subset_space h (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull s
        hxs))
    obtain ⟨a, b, hab, hcofaces⟩ := hK.codimension_one_cofaces_of_notMem_boundary K hs hsc hsB
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1 := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    exact neighbors_eq_pair_of_transverse_cofaces K L G hcard hspace hcarrier hs ht hsmax htmax
      hxs hxt hxG hcompl hab hcofaces
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 0 := by omega
    have hcompl : IsCompl (vectorSpan ℝ (s : Set E)) (vectorSpan ℝ (t : Set E)) :=
      IsCompl.of_eq (Submodule.finrank_eq_zero.mp hinf) hst
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    have hspace' : G.space = L.space ∩ K.space := hspace.trans (Set.inter_comm _ _)
    have hcarrier' : ∀ u ∈ G.faces, ∃ v ∈ L.faces, ∃ z ∈ K.faces,
        convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E) := by
      intro u hu
      obtain ⟨v, hv, z, hz, hsub⟩ := hcarrier u hu
      exact ⟨z, hz, v, hv, fun q hq => (hsub hq).symm⟩
    have htB : t ∉ (boundaryComplex (n + 1) L).faces := fun h =>
      hxL ((boundaryComplex (n + 1) L).convexHull_subset_space h (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull t
        hxt))
    obtain ⟨a, b, hab, hcofaces⟩ := hL.codimension_one_cofaces_of_notMem_boundary L ht htc htB
    have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card + 1 := by
      intro u hu _
      rw [htc]
      exact hL.card_le L hu
    exact neighbors_eq_pair_of_transverse_cofaces L K G hcard hspace' hcarrier' ht hs htmax hsmax
      hxt hxs hxG hcompl.symm hab hcofaces
  · have hinf : Module.finrank ℝ
        (vectorSpan ℝ (s : Set E) ⊓ vectorSpan ℝ (t : Set E) : Submodule ℝ E) = 1 := by omega
    have hsmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card := by
      intro u hu _
      rw [hsc]
      exact hK.card_le K hu
    have htmax : ∀ u ∈ L.faces, t ⊆ u → u.card ≤ t.card := by
      intro u hu _
      rw [htc]
      exact hL.card_le L hu
    exact (neighbors_eq_pair_of_finrank_inter_eq_one K L G hcard hspace hcarrier
      hs ht hsmax htmax hxs hxt hxG hinf)

open Classical in
theorem isCombinatorialManifoldWithBoundary_inter_of_transverse_faces [FiniteDimensional ℝ E]
    (K L G : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces] [Finite G.faces]
    {m n : ℕ} (hK : IsCombinatorialManifoldWithBoundary (m + 1) K)
    (hL : IsCombinatorialManifoldWithBoundary (n + 1) L)
    (hdimE : Module.finrank ℝ E = m + n + 1) (hspace : G.space = K.space ∩ L.space)
    (hcarrier : ∀ u ∈ G.faces, ∃ v ∈ K.faces, ∃ z ∈ L.faces,
      convexHull ℝ (u : Set E) ⊆ convexHull ℝ (v : Set E) ∩ convexHull ℝ (z : Set E))
    (htrans : ∀ s ∈ K.faces, ∀ t ∈ L.faces,
      (convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
        vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤) :
    IsCombinatorialManifoldWithBoundary 1 G := by
  have hcard : ∀ u ∈ G.faces, u.card ≤ 2 := by
    intro u hu
    obtain ⟨s, hs, t, ht, hsub⟩ := hcarrier u hu
    have hune := G.nonempty_of_mem_faces hu
    obtain ⟨p, hp⟩ := hune
    have hpst := hsub (subset_convexHull ℝ _ hp)
    have hst := htrans s hs t ht ⟨p, hpst⟩
    have hsub' : (u : Set E) ⊆ (fun x : E => x + 0) '' convexHull ℝ (s : Set E) ∩
        convexHull ℝ (t : Set E) := by
      simpa only [add_zero, Set.image_id'] using (subset_convexHull ℝ (u : Set E)).trans hsub
    have hbound := card_add_finrank_le_of_subset_transverse_faces K L hs ht (G.indep hu)
      (G.nonempty_of_mem_faces hu) 0 hsub' hst
    have hsbound := hK.card_le K hs
    have htbound := hL.card_le L ht
    omega
  apply (isCombinatorialManifoldWithBoundary_one_iff G).mpr
  refine ⟨hcard, fun x hxG => ?_⟩
  have hxspace : x ∈ G.space := G.subset_space hxG (Finset.mem_singleton_self _)
  rw [hspace] at hxspace
  obtain ⟨s, hs, hxs⟩ := exists_face_mem_openSimplex K hxspace.1
  obtain ⟨t, ht, hxt⟩ := exists_face_mem_openSimplex L hxspace.2
  have hst := htrans s hs t ht ⟨x, DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxs,
    DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hxt⟩
  exact neighbors_singleton_or_pair_of_transverse_face K L G hK hL hdimE hcard hspace
    hcarrier hs ht hxs hxt hxG hst

open Classical in
theorem exists_isCombinatorialManifoldWithBoundary_inter_of_transverse_faces [FiniteDimensional ℝ E]
    (K L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces] {m n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (m + 1) K)
    (hL : IsCombinatorialManifoldWithBoundary (n + 1) L)
    (hdimE : Module.finrank ℝ E = m + n + 1)
    (htrans : ∀ s ∈ K.faces, ∀ t ∈ L.faces,
      (convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
        vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤) :
    ∃ G : Geometry.SimplicialComplex ℝ E, G.faces.Finite ∧ G.space = K.space ∩ L.space ∧
      IsCombinatorialManifoldWithBoundary 1 G := by
  have htrans' : ∀ s ∈ K.faces, ∀ t ∈ L.faces,
      ((fun x : E => x + 0) '' convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
        vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ := by
    simpa only [add_zero, Set.image_id'] using htrans
  obtain ⟨G, hGfin, hGspace, hGfaces⟩ := exists_triangulation_inter_of_transverse_faces K L 0
    htrans'
  have : Finite G.faces := hGfin.to_subtype
  have hspace : G.space = K.space ∩ L.space := by
    simpa only [add_zero, Set.image_id'] using hGspace
  refine ⟨G, hGfin, hspace, ?_⟩
  apply isCombinatorialManifoldWithBoundary_inter_of_transverse_faces K L G hK hL hdimE hspace
    (htrans := htrans)
  intro u hu
  obtain ⟨s, hs, t, ht, hsub, _⟩ := hGfaces u hu
  exact ⟨s, hs, t, ht, by simpa only [add_zero, Set.image_id'] using hsub⟩

theorem simplicialMap_eqOn_affine {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (A : E →ᵃ[ℝ] F) :
    EqOn (simplicialMap K A) A K.space := by
  intro x hx
  obtain ⟨s, hs, hxs⟩ := K.mem_space_iff.mp hx
  rw [simplicialMap_eq_of_mem K A hs hxs,
    ← affineMap_apply_sum_smul A (sum_weights hxs), sum_weights_smul hxs]

noncomputable def affineImage {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (A : E ≃ᵃ[ℝ] F) : Geometry.SimplicialComplex ℝ F := by
  classical
  refine simplicialImage K A.toAffineMap (fun s hs =>
    affineIndependent_image_of_injOn_convexHull A.toAffineMap (K.indep hs) A.injective.injOn) ?_
  intro x hx y hy hxy
  apply A.injective
  exact ((simplicialMap_eqOn_affine K A.toAffineMap) hx).symm.trans
    (hxy.trans ((simplicialMap_eqOn_affine K A.toAffineMap) hy))

open Classical in
theorem mem_affineImage_faces_iff {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (A : E ≃ᵃ[ℝ] F) {t : Finset F} :
    t ∈ (affineImage K A).faces ↔ ∃ s ∈ K.faces, t = s.image A := Iff.rfl

theorem affineImage_faces_finite {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] (A : E ≃ᵃ[ℝ] F) :
    (affineImage K A).faces.Finite := by
  classical
  exact simplicialImage_faces_finite _ _ _ _

theorem affineImage_space {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    (K : Geometry.SimplicialComplex ℝ E) (A : E ≃ᵃ[ℝ] F) :
    (affineImage K A).space = A '' K.space := by
  classical
  exact (simplicialImage_space K A.toAffineMap _ _).trans
    (image_congr (simplicialMap_eqOn_affine K A.toAffineMap))

theorem isPLHomeomorphOn_affineImage {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ E] [FiniteDimensional ℝ F] (K : Geometry.SimplicialComplex ℝ E)
    [Finite K.faces] (A : E ≃ᵃ[ℝ] F) : IsPLHomeomorphOn A K.space (affineImage K A).space := by
  classical
  unfold affineImage
  exact (isPLHomeomorphOn_simplicialImage _ _ _ _).congr
    (simplicialMap_eqOn_affine K A.toAffineMap).symm

open Classical in
theorem exists_small_homeomorph_transverse_affineImage [FiniteDimensional ℝ E]
    (K L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces]
    {U : Set E} (hU : IsOpen U) (hKU : K.space ⊆ U) {ε : ℝ} (hε : 0 < ε) :
    ∃ (a : E) (h : E → E), ‖a‖ < ε ∧ IsPLHomeomorphOn h univ univ ∧
      (∀ x, dist (h x) x < ε) ∧ EqOn h id Uᶜ ∧
      (affineImage K (AffineEquiv.constVAdd ℝ E a)).space = h '' K.space ∧
      ∀ s ∈ (affineImage K (AffineEquiv.constVAdd ℝ E a)).faces, ∀ t ∈ L.faces,
        (convexHull ℝ (s : Set E) ∩ convexHull ℝ (t : Set E)).Nonempty →
          vectorSpan ℝ (s : Set E) ⊔ vectorSpan ℝ (t : Set E) = ⊤ := by
  obtain ⟨a, h, ha, hh, hclose, hfix, heq, htrans⟩ :=
    exists_small_homeomorph_transverse_faces K L hU hKU hε
  let A := AffineEquiv.constVAdd ℝ E a
  have hA : (A : E → E) = fun x => x + a := by
    funext x
    change a + x = x + a
    exact add_comm _ _
  have hKA : (affineImage K A).space = h '' K.space := by
    rw [affineImage_space, hA]
    exact image_congr heq.symm
  refine ⟨a, h, ha, hh, hclose, hfix, hKA, ?_⟩
  have hspan : ∀ s : Finset E, vectorSpan ℝ ((s.image A : Finset E) : Set E) =
      vectorSpan ℝ (s : Set E) := by
    intro s
    rw [Finset.coe_image]
    change vectorSpan ℝ (A.toAffineMap '' (s : Set E)) = vectorSpan ℝ (s : Set E)
    rw [← A.toAffineMap.map_vectorSpan]
    change Submodule.map (LinearMap.id : E →ₗ[ℝ] E) (vectorSpan ℝ (s : Set E)) =
      vectorSpan ℝ (s : Set E)
    exact Submodule.map_id _
  intro s hs t ht hinter
  obtain ⟨u, hu, rfl⟩ := (mem_affineImage_faces_iff K A).mp hs
  rw [hspan]
  apply htrans u hu t ht
  have hhull : convexHull ℝ ((u.image A : Finset E) : Set E) =
      h '' convexHull ℝ (u : Set E) := by
    rw [Finset.coe_image]
    change convexHull ℝ (A.toAffineMap '' (u : Set E)) = h '' convexHull ℝ (u : Set E)
    rw [← A.toAffineMap.image_convexHull]
    apply image_congr
    intro x hx
    change A x = h x
    rw [hA]
    exact (heq (K.convexHull_subset_space hu hx)).symm
  rwa [hhull] at hinter

open Classical in
theorem exists_small_homeomorph_inter_isCombinatorialManifoldWithBoundary [FiniteDimensional ℝ E]
    (K L : Geometry.SimplicialComplex ℝ E) [Finite K.faces] [Finite L.faces] {m n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (m + 1) K)
    (hL : IsCombinatorialManifoldWithBoundary (n + 1) L)
    (hdimE : Module.finrank ℝ E = m + n + 1) {U : Set E}
    (hU : IsOpen U) (hKU : K.space ⊆ U) {ε : ℝ} (hε : 0 < ε) :
    ∃ (h : E → E) (G : Geometry.SimplicialComplex ℝ E),
      IsPLHomeomorphOn h univ univ ∧ (∀ x, dist (h x) x < ε) ∧ EqOn h id Uᶜ ∧
        G.faces.Finite ∧ G.space = h '' K.space ∩ L.space ∧
          IsCombinatorialManifoldWithBoundary 1 G := by
  obtain ⟨a, h, _, hh, hclose, hfix, hKA, htrans⟩ :=
    exists_small_homeomorph_transverse_affineImage K L hU hKU hε
  let A := AffineEquiv.constVAdd ℝ E a
  let K' := affineImage K A
  have : Finite K'.faces := (affineImage_faces_finite K A).to_subtype
  have hK' : IsCombinatorialManifoldWithBoundary (m + 1) K' :=
    hK.of_isPLHomeomorphOn (isPLHomeomorphOn_affineImage K A)
  obtain ⟨G, hGfin, hGspace, hGman⟩ :=
    exists_isCombinatorialManifoldWithBoundary_inter_of_transverse_faces K' L hK' hL hdimE htrans
  rw [hKA] at hGspace
  exact ⟨h, G, hh, hclose, hfix, hGfin, hGspace, hGman⟩

theorem isPLHomeomorphOn_shear [FiniteDimensional ℝ E] (ℓ : E →ₗ[ℝ] ℝ) {v : E}
    (hv : ℓ v = 0) {φ : ℝ → ℝ} (hφ : IsPiecewiseAffineOn φ univ) :
    IsPLHomeomorphOn (fun x => x + φ (ℓ x) • v) univ univ := by
  have hℓ : IsPiecewiseAffineOn ℓ univ :=
    isPiecewiseAffineOn_of_affine ℓ.toAffineMap isOpen_univ
  have hcomp : IsPiecewiseAffineOn (fun x => φ (ℓ x)) univ := by
    change IsPiecewiseAffineOn (φ ∘ ℓ) univ
    simpa only [preimage_univ, inter_self] using hφ.comp hℓ
  have hpl : ∀ w : E, IsPiecewiseAffineOn (fun x => x + φ (ℓ x) • w) univ := by
    intro w
    exact (isPiecewiseAffineOn_id isOpen_univ).add
      (hcomp.affine_comp (LinearMap.toSpanSingleton ℝ E w).toAffineMap)
  let f : E → E := fun x => x + φ (ℓ x) • v
  let g : E → E := fun x => x + φ (ℓ x) • (-v)
  have hleft : Function.LeftInverse g f := by
    intro x
    change x + φ (ℓ x) • v + φ (ℓ (x + φ (ℓ x) • v)) • (-v) = x
    rw [map_add, map_smul, hv, smul_eq_mul, mul_zero, add_zero, smul_neg, add_neg_cancel_right]
  have hright : Function.RightInverse g f := by
    intro x
    change x + φ (ℓ x) • (-v) + φ (ℓ (x + φ (ℓ x) • (-v))) • v = x
    rw [map_add, map_smul, map_neg, hv, neg_zero, smul_eq_mul, mul_zero, add_zero, smul_neg]
    abel
  have hbij : BijOn f univ univ :=
    ⟨mapsTo_univ _ _, fun _ _ _ _ h => hleft.injective h,
      fun y _ => ⟨g y, mem_univ _, hright y⟩⟩
  refine ⟨hbij, hpl v, (hpl (-v)).congr fun y hy => ?_⟩
  exact hleft.injective ((hbij.invOn_invFunOn.2 hy).trans (hright y).symm)

open Classical in
theorem exists_isPLHomeomorphOn_straighten_rays_sub_mem [FiniteDimensional ℝ E]
    (ℓ : E →ₗ[ℝ] ℝ) {u v : E} (hu : 0 < ℓ u) (hv : ℓ v < 0) :
    ∃ h : E → E, IsPLHomeomorphOn h univ univ ∧ EqOn h id (LinearMap.ker ℓ : Set E) ∧
      (∀ r : ℝ, 0 ≤ r → h (r • u) = r • u) ∧
      (∀ r : ℝ, 0 ≤ r → h (r • v) = (r * (ℓ v / ℓ u)) • u) ∧
      (∀ x y, ℓ x = 0 → h (x + y) = x + h y) ∧
      (∀ W : Submodule ℝ E, u ∈ W → v ∈ W → h '' (W : Set E) = (W : Set E)) ∧
      ∀ W : Submodule ℝ E, u ∈ W → v ∈ W → ∀ x, h x - x ∈ W := by
  let w : E := (ℓ u)⁻¹ • u - (ℓ v)⁻¹ • v
  have hw : ℓ w = 0 := by
    dsimp [w]
    rw [map_sub, map_smul, map_smul]
    change (ℓ u)⁻¹ * ℓ u - (ℓ v)⁻¹ * ℓ v = 0
    rw [inv_mul_cancel₀ hu.ne', inv_mul_cancel₀ hv.ne, sub_self]
  have hmin : IsPiecewiseAffineOn (fun r : ℝ => min r 0) univ :=
    (isPiecewiseAffineOn_id isOpen_univ).min
      (isPiecewiseAffineOn_of_affine (AffineMap.const ℝ ℝ 0) isOpen_univ)
  let h : E → E := fun x => x + min (ℓ x) 0 • w
  have hh : IsPLHomeomorphOn h univ univ := isPLHomeomorphOn_shear ℓ hw hmin
  refine ⟨h, hh, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro x hx
    have hx0 : ℓ x = 0 := hx
    change x + min (ℓ x) 0 • w = x
    rw [hx0, min_self, zero_smul, add_zero]
  · intro r hr
    change r • u + min (ℓ (r • u)) 0 • w = r • u
    rw [map_smul]
    change r • u + min (r * ℓ u) 0 • w = r • u
    rw [min_eq_right (mul_nonneg hr hu.le), zero_smul, add_zero]
  · intro r hr
    change r • v + min (ℓ (r • v)) 0 • w = (r * (ℓ v / ℓ u)) • u
    rw [map_smul]
    change r • v + min (r * ℓ v) 0 • w = (r * (ℓ v / ℓ u)) • u
    rw [min_eq_left (mul_nonpos_of_nonneg_of_nonpos hr hv.le)]
    dsimp [w]
    simp only [smul_sub, smul_smul, mul_assoc, mul_inv_cancel₀ hv.ne, mul_one, div_eq_mul_inv]
    abel
  · intro x y hx
    change x + y + min (ℓ (x + y)) 0 • w = x + (y + min (ℓ y) 0 • w)
    rw [map_add, hx, zero_add, add_assoc]
  · intro W huW hvW
    have hwW : w ∈ W := W.sub_mem (W.smul_mem _ huW) (W.smul_mem _ hvW)
    apply Subset.antisymm
    · rintro _ ⟨x, hx, rfl⟩
      exact W.add_mem hx (W.smul_mem _ hwW)
    · intro y hy
      obtain ⟨x, _, hxy⟩ := hh.bijOn.surjOn (mem_univ y)
      have hxW : x ∈ W := by
        have hy' : x + min (ℓ x) 0 • w ∈ W := by
          change x + min (ℓ x) 0 • w = y at hxy
          rw [hxy]
          exact hy
        exact (W.add_mem_iff_left (W.smul_mem (min (ℓ x) 0) hwW)).mp hy'
      exact ⟨x, hxW, hxy⟩
  · intro W huW hvW x
    have hwW : w ∈ W := W.sub_mem (W.smul_mem _ huW) (W.smul_mem _ hvW)
    change (x + min (ℓ x) 0 • w) - x ∈ W
    simpa only [add_sub_cancel_left] using W.smul_mem (min (ℓ x) 0) hwW

open Classical in
theorem exists_isPLHomeomorphOn_straighten_rays [FiniteDimensional ℝ E]
    (ℓ : E →ₗ[ℝ] ℝ) {u v : E} (hu : 0 < ℓ u) (hv : ℓ v < 0) :
    ∃ h : E → E, IsPLHomeomorphOn h univ univ ∧ EqOn h id (LinearMap.ker ℓ : Set E) ∧
      (∀ r : ℝ, 0 ≤ r → h (r • u) = r • u) ∧
      (∀ r : ℝ, 0 ≤ r → h (r • v) = (r * (ℓ v / ℓ u)) • u) ∧
      (∀ x y, ℓ x = 0 → h (x + y) = x + h y) ∧
      ∀ W : Submodule ℝ E, u ∈ W → v ∈ W → h '' (W : Set E) = (W : Set E) := by
  obtain ⟨h, hh, hfix, hru, hrv, hadd, hsubspace, -⟩ :=
    exists_isPLHomeomorphOn_straighten_rays_sub_mem ℓ hu hv
  exact ⟨h, hh, hfix, hru, hrv, hadd, hsubspace⟩

theorem exists_linearMap_eq_one_neg_of_disjoint {V : Type*} [AddCommGroup V] [Module ℝ V]
    {S T : Submodule ℝ V} (hdis : Disjoint S T) {u v : V} (huT : u ∈ T) (hvT : v ∈ T)
    (hu : u ≠ 0) (hv : v ≠ 0) (hnot : ∀ c : ℝ, 0 < c → v ≠ c • u) :
    ∃ ℓ : V →ₗ[ℝ] ℝ, S ≤ LinearMap.ker ℓ ∧ ℓ u = 1 ∧ ℓ v < 0 := by
  classical
  have huS : u ∉ S := fun hus => hu (Submodule.disjoint_def.mp hdis _ hus huT)
  obtain ⟨f, hf, hfu⟩ := LinearMap.exists_extend_of_notMem (0 : S →ₗ[ℝ] ℝ) huS 1
  have hfS : S ≤ LinearMap.ker f := by
    intro x hx
    have h := congrArg (fun L : S →ₗ[ℝ] ℝ => L ⟨x, hx⟩) hf
    change f x = 0 at h
    exact h
  let P : Submodule ℝ V := S ⊔ Submodule.span ℝ {u}
  by_cases hvP : v ∈ P
  · obtain ⟨s, hs, w, hw, hswv⟩ := Submodule.mem_sup.mp hvP
    obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hw
    have hsT : s ∈ T := by
      have heq : s = v - c • u := by rw [← hswv]; abel
      rw [heq]
      exact T.sub_mem hvT (T.smul_mem _ huT)
    have hs0 := Submodule.disjoint_def.mp hdis _ hs hsT
    rw [hs0, zero_add] at hswv
    have hcne : c ≠ 0 := by
      intro hc0
      rw [hc0, zero_smul] at hswv
      exact hv hswv.symm
    have hcle : c ≤ 0 := le_of_not_gt fun hc => hnot c hc hswv.symm
    refine ⟨f, hfS, hfu, ?_⟩
    rw [← hswv, map_smul, hfu]
    change c * 1 < 0
    simpa only [mul_one] using lt_of_le_of_ne hcle hcne
  · obtain ⟨g, hg, hgv⟩ := LinearMap.exists_extend_of_notMem (f.domRestrict P) hvP (-1)
    have hgP : ∀ x ∈ P, g x = f x := by
      intro x hx
      exact congrArg (fun L : P →ₗ[ℝ] ℝ => L ⟨x, hx⟩) hg
    refine ⟨g, ?_, ?_, by rw [hgv]; norm_num⟩
    · intro x hx
      have hfx : f x = 0 := hfS hx
      change g x = 0
      rw [hgP x (Submodule.mem_sup_left hx), hfx]
    · rw [hgP u (Submodule.mem_sup_right (Submodule.subset_span (Set.mem_singleton u))), hfu]

open Classical in
theorem exists_isPLHomeomorphOn_straighten_two_halfSpaces_sub_mem [FiniteDimensional ℝ E]
    {S T : Submodule ℝ E} (hdis : Disjoint S T) {u v : E} (huT : u ∈ T) (hvT : v ∈ T)
    (hu : u ≠ 0) (hv : v ≠ 0) (hnot : ∀ c : ℝ, 0 < c → v ≠ c • u) :
    ∃ h : E → E, IsPLHomeomorphOn h univ univ ∧ EqOn h id (S : Set E) ∧
      h '' (T : Set E) = (T : Set E) ∧
      h '' ({x | ∃ s ∈ S, ∃ r : ℝ, 0 ≤ r ∧ x = s + r • u} ∪
        {x | ∃ s ∈ S, ∃ r : ℝ, 0 ≤ r ∧ x = s + r • v}) =
          (S ⊔ Submodule.span ℝ {u} : Submodule ℝ E) ∧ ∀ x, h x - x ∈ T := by
  obtain ⟨ℓ, hℓS, hℓu, hℓv⟩ := exists_linearMap_eq_one_neg_of_disjoint hdis huT hvT hu hv hnot
  have hℓupos : 0 < ℓ u := by rw [hℓu]; norm_num
  obtain ⟨h, hh, hfix, hru, hrv, hadd, hsubspace, hsub⟩ :=
    exists_isPLHomeomorphOn_straighten_rays_sub_mem ℓ hℓupos hℓv
  have huform : ∀ s ∈ S, ∀ r : ℝ, 0 ≤ r → h (s + r • u) = s + r • u := by
    intro s hs r hr
    rw [hadd s (r • u) (hℓS hs), hru r hr]
  have hvform : ∀ s ∈ S, ∀ r : ℝ, 0 ≤ r → h (s + r • v) = s + (r * ℓ v) • u := by
    intro s hs r hr
    rw [hadd s (r • v) (hℓS hs), hrv r hr, hℓu, div_one]
  refine ⟨h, hh, hfix.mono hℓS, hsubspace T huT hvT, ?_, hsub T huT hvT⟩
  have huP : u ∈ S ⊔ Submodule.span ℝ {u} :=
    Submodule.mem_sup_right (Submodule.subset_span (Set.mem_singleton u))
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    rcases hx with ⟨s, hs, r, hr, rfl⟩ | ⟨s, hs, r, hr, rfl⟩
    · rw [huform s hs r hr]
      exact Submodule.add_mem _ (Submodule.mem_sup_left hs) (Submodule.smul_mem _ _ huP)
    · rw [hvform s hs r hr]
      exact Submodule.add_mem _ (Submodule.mem_sup_left hs) (Submodule.smul_mem _ _ huP)
  · intro x hx
    obtain ⟨s, hs, w, hw, hsw⟩ := Submodule.mem_sup.mp hx
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hw
    by_cases hr : 0 ≤ r
    · exact ⟨s + r • u, Or.inl ⟨s, hs, r, hr, rfl⟩, (huform s hs r hr).trans hsw⟩
    · have hrc : 0 ≤ r / ℓ v := div_nonneg_of_nonpos (le_of_not_ge hr) hℓv.le
      refine ⟨s + (r / ℓ v) • v, Or.inr ⟨s, hs, r / ℓ v, hrc, rfl⟩, ?_⟩
      rw [hvform s hs _ hrc, div_mul_cancel₀ _ hℓv.ne]
      exact hsw

open Classical in
theorem exists_isPLHomeomorphOn_straighten_two_halfSpaces [FiniteDimensional ℝ E]
    {S T : Submodule ℝ E} (hdis : Disjoint S T) {u v : E} (huT : u ∈ T) (hvT : v ∈ T)
    (hu : u ≠ 0) (hv : v ≠ 0) (hnot : ∀ c : ℝ, 0 < c → v ≠ c • u) :
    ∃ h : E → E, IsPLHomeomorphOn h univ univ ∧ EqOn h id (S : Set E) ∧
      h '' (T : Set E) = (T : Set E) ∧
      h '' ({x | ∃ s ∈ S, ∃ r : ℝ, 0 ≤ r ∧ x = s + r • u} ∪
        {x | ∃ s ∈ S, ∃ r : ℝ, 0 ≤ r ∧ x = s + r • v}) =
          (S ⊔ Submodule.span ℝ {u} : Submodule ℝ E) := by
  obtain ⟨h, hh, hfix, hT, hfold, -⟩ :=
    exists_isPLHomeomorphOn_straighten_two_halfSpaces_sub_mem hdis huT hvT hu hv hnot
  exact ⟨h, hh, hfix, hT, hfold⟩

theorem eventually_mem_halfSpaces_iff_exists_pos_smul_mem [FiniteDimensional ℝ E]
    {ι : Type*} [Finite ι] (ℓ : ι → E →ₗ[ℝ] ℝ) (b : ι → ℝ) {x : E}
    (hx : ∀ i, ℓ i x ≤ b i) :
    ∀ᶠ y in 𝓝 x, (∀ i, ℓ i y ≤ b i) ↔
      ∃ r : ℝ, 0 < r ∧ ∀ i, ℓ i (x + r • (y - x)) ≤ b i := by
  have hopen : IsOpen (⋂ i : {j // ℓ j x < b j}, {y | ℓ i.val y < b i.val}) :=
    isOpen_iInter_of_finite fun i => isOpen_lt (ℓ i.val).continuous_of_finiteDimensional
      continuous_const
  have hxin : x ∈ ⋂ i : {j // ℓ j x < b j}, {y | ℓ i.val y < b i.val} :=
    mem_iInter.mpr fun i => i.property
  apply Filter.mem_of_superset (hopen.mem_nhds hxin)
  intro y hy
  constructor
  · intro hyall
    exact ⟨1, one_pos, by simpa only [one_smul, add_sub_cancel] using hyall⟩
  · rintro ⟨r, hr, hmem⟩ i
    rcases lt_or_eq_of_le (hx i) with hi | hi
    · exact (mem_iInter.mp hy ⟨i, hi⟩).le
    · have hbound := hmem i
      rw [map_add, map_smul, map_sub, hi] at hbound
      change b i + r * (ℓ i y - b i) ≤ b i at hbound
      nlinarith

theorem IsHPolytope.eventually_mem_iff_exists_pos_smul_mem [FiniteDimensional ℝ E]
    {P : Set E} (hP : IsHPolytope P) {x : E} (hx : x ∈ P) :
    ∀ᶠ y in 𝓝 x, y ∈ P ↔ ∃ r : ℝ, 0 < r ∧ x + r • (y - x) ∈ P := by
  obtain ⟨_, ι, hι, ℓ, b, rfl⟩ := hP
  have := hι
  exact eventually_mem_halfSpaces_iff_exists_pos_smul_mem ℓ b hx

theorem exists_pos_smul_mem_convexHull_iff_mem_vectorSpan {s : Finset E} {x d : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) :
    (∃ r : ℝ, 0 < r ∧ x + r • d ∈ convexHull ℝ (s : Set E)) ↔
      d ∈ vectorSpan ℝ (s : Set E) := by
  constructor
  · rintro ⟨r, hr, hmem⟩
    have hdir : r • d ∈ vectorSpan ℝ (s : Set E) := by
      simpa only [direction_affineSpan, vsub_eq_sub, add_sub_cancel_left] using
        AffineSubspace.vsub_mem_direction (convexHull_subset_affineSpan _ hmem)
          (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hx))
    have h := Submodule.smul_mem _ r⁻¹ hdir
    simpa only [smul_smul, inv_mul_cancel₀ hr.ne', one_smul] using h
  · intro hd
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp
      (eventually_mem_openSimplex_of_mem_vectorSpan hx hd)
    have hpos : 0 < ε / 2 := by positivity
    have hmem : ε / 2 ∈ ball (0 : ℝ) ε := by
      simp only [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos hpos]
      linarith
    exact ⟨ε / 2, hpos, DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ (hball hmem)⟩

theorem eventually_mem_convexHull_iff_sub_mem_vectorSpan [FiniteDimensional ℝ E]
    {s : Finset E} (hs : AffineIndependent ℝ ((↑) : s → E)) {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) :
    ∀ᶠ y in 𝓝 x, y ∈ convexHull ℝ (s : Set E) ↔ y - x ∈ vectorSpan ℝ (s : Set E) := by
  have hlocal := (isHPolytope_convexHull_of_affineIndependent s
    hs).eventually_mem_iff_exists_pos_smul_mem
    (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hx)
  filter_upwards [hlocal] with y hy
  exact hy.trans (exists_pos_smul_mem_convexHull_iff_mem_vectorSpan hx)

open Classical in
theorem exists_pos_smul_mem_convexHull_insert_iff {s : Finset E} {x w d : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hw : w ∉ s) :
    (∃ r : ℝ, 0 < r ∧ x + r • d ∈ convexHull ℝ ((insert w s : Finset E) : Set E)) ↔
      ∃ z ∈ vectorSpan ℝ (s : Set E), ∃ t : ℝ, 0 ≤ t ∧ d = z + t • (w - x) := by
  constructor
  · rintro ⟨r, hr, hmem⟩
    rcases exists_combo_of_mem_convexHull_insert hw hmem with hq | ⟨p, hp, c, hc, hc1, hq⟩
    · refine ⟨0, Submodule.zero_mem _, r⁻¹, (inv_pos.mpr hr).le, ?_⟩
      have hrd : r • d = w - x := by rw [← hq, add_sub_cancel_left]
      rw [zero_add, ← hrd, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
    · have hpdir : p - x ∈ vectorSpan ℝ (s : Set E) := by
        simpa only [direction_affineSpan, vsub_eq_sub] using AffineSubspace.vsub_mem_direction
          (convexHull_subset_affineSpan _ hp)
          (convexHull_subset_affineSpan _ (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hx))
      have hrd : r • d = c • (p - x) + (1 - c) • (w - x) := by
        calc
          r • d = (x + r • d) - x := by abel
          _ = (w + c • (p - w)) - x := by rw [hq]
          _ = c • (p - x) + (1 - c) • (w - x) := by module
      refine ⟨(c / r) • (p - x), Submodule.smul_mem _ _ hpdir,
        (1 - c) / r, div_nonneg (sub_nonneg.mpr hc1) hr.le, ?_⟩
      calc
        d = r⁻¹ • (r • d) := by rw [smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
        _ = (c / r) • (p - x) + ((1 - c) / r) • (w - x) := by
          rw [hrd]
          simp only [smul_add, smul_smul, div_eq_inv_mul]
  · rintro ⟨z, hz, t, ht, hd⟩
    rcases eq_or_lt_of_le ht with ht0 | htpos
    · have hdz : d = z := by rw [← ht0, zero_smul, add_zero] at hd; exact hd
      obtain ⟨r, hr, hmem⟩ := (exists_pos_smul_mem_convexHull_iff_mem_vectorSpan hx).mpr (hdz ▸ hz)
      refine ⟨r, hr, convexHull_mono ?_ hmem⟩
      exact Finset.coe_subset.mpr (Finset.subset_insert _ _)
    · have hray := eventually_mem_openSimplex_insert_of_mem_vectorSpan hx
        (Submodule.smul_mem _ t⁻¹ hz) hw
      obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hray
      have hpos : 0 < ε / 2 := by positivity
      have hmem : ε / 2 ∈ ball (0 : ℝ) ε := by
        simp only [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos hpos]
        linarith
      have hq := DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ (hball hmem hpos)
      have hd' : d = t • (w - x + t⁻¹ • z) := by
        rw [smul_add, smul_smul, mul_inv_cancel₀ htpos.ne', one_smul, add_comm]
        exact hd
      refine ⟨(ε / 2) / t, div_pos hpos htpos, ?_⟩
      rw [hd', smul_smul, div_mul_cancel₀ _ htpos.ne']
      exact hq

open Classical in
theorem eventually_mem_convexHull_insert_iff [FiniteDimensional ℝ E] {s : Finset E} {w x : E}
    (hs : AffineIndependent ℝ ((↑) : ↥(insert w s : Finset E) → E))
    (hx : x ∈ Analysis.Convex.openSimplex s) (hw : w ∉ s) :
    ∀ᶠ y in 𝓝 x, y ∈ convexHull ℝ ((insert w s : Finset E) : Set E) ↔
      ∃ z ∈ vectorSpan ℝ (s : Set E), ∃ t : ℝ, 0 ≤ t ∧ y - x = z + t • (w - x) := by
  have hxmem : x ∈ convexHull ℝ ((insert w s : Finset E) : Set E) :=
    convexHull_mono (Finset.coe_subset.mpr (Finset.subset_insert _ _))
      (DifferentialGeometry.Analysis.Convex.openSimplex_subset_convexHull _ hx)
  have hlocal := (isHPolytope_convexHull_of_affineIndependent (insert w s)
    hs).eventually_mem_iff_exists_pos_smul_mem hxmem
  filter_upwards [hlocal] with y hy
  exact hy.trans (exists_pos_smul_mem_convexHull_insert_iff hx hw)

theorem eventually_mem_space_iff_mem_coface (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces]
    {s : Finset E} (hs : s ∈ K.faces) {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) :
    ∀ᶠ y in 𝓝 x, y ∈ K.space ↔
      ∃ u ∈ K.faces, s ⊆ u ∧ y ∈ convexHull ℝ (u : Set E) := by
  obtain ⟨U, hU, hUsub⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp (closedStar_mem_nhdsWithin K
    x)
  filter_upwards [hU] with y hy
  constructor
  · intro hyK
    have hstar := hUsub ⟨hy, hyK⟩
    obtain ⟨u, ⟨hu, hxu⟩, hyu⟩ := mem_iUnion₂.mp hstar
    exact ⟨u, hu, face_subset_of_mem_openSimplex_of_mem_convexHull K hs hu hx hxu, hyu⟩
  · rintro ⟨u, hu, _, hyu⟩
    exact K.convexHull_subset_space hu hyu

theorem eventually_mem_space_iff_sub_mem_vectorSpan [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {s : Finset E} (hs : s ∈ K.faces)
    (hmax : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card) {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) :
    ∀ᶠ y in 𝓝 x, y ∈ K.space ↔ y - x ∈ vectorSpan ℝ (s : Set E) := by
  filter_upwards [eventually_mem_space_iff_mem_coface K hs hx,
    eventually_mem_convexHull_iff_sub_mem_vectorSpan (K.indep hs) hx] with y hcoface hsimplex
  constructor
  · intro hy
    obtain ⟨u, hu, hsu, hyu⟩ := hcoface.mp hy
    have hus : u = s := (Finset.eq_of_subset_of_card_le hsu (hmax u hu hsu)).symm
    exact hsimplex.mp (hus ▸ hyu)
  · intro hy
    exact K.convexHull_subset_space hs (hsimplex.mpr hy)

open Classical in
theorem eventually_mem_space_iff_mem_codimension_one_cone [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {s : Finset E} (hs : s ∈ K.faces)
    (hbound : ∀ u ∈ K.faces, s ⊆ u → u.card ≤ s.card + 1)
    (hcoface : ∃ w, w ∉ s ∧ insert w s ∈ K.faces) {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) :
    ∀ᶠ y in 𝓝 x, y ∈ K.space ↔ ∃ w, w ∉ s ∧ insert w s ∈ K.faces ∧
      ∃ z ∈ vectorSpan ℝ (s : Set E), ∃ r : ℝ, 0 ≤ r ∧ y - x = z + r • (w - x) := by
  let A : Set E := {w | w ∉ s ∧ insert w s ∈ K.faces}
  have hAfin : A.Finite := by
    apply ((Set.toFinite K.faces).biUnion fun u _ => u.finite_toSet).subset
    intro w hw
    exact mem_biUnion hw.2 (Finset.mem_insert_self _ _)
  have : Finite A := hAfin.to_subtype
  have hall : ∀ᶠ y in 𝓝 x, ∀ w : A,
      y ∈ convexHull ℝ ((insert (w : E) s : Finset E) : Set E) ↔
        ∃ z ∈ vectorSpan ℝ (s : Set E), ∃ r : ℝ, 0 ≤ r ∧ y - x = z + r • ((w : E) - x) :=
    Filter.eventually_all.mpr fun w => eventually_mem_convexHull_insert_iff
      (K.indep w.property.2) hx w.property.1
  filter_upwards [eventually_mem_space_iff_mem_coface K hs hx,
    eventually_mem_convexHull_iff_sub_mem_vectorSpan (K.indep hs) hx, hall] with y hlocal hbase hall
  constructor
  · intro hy
    obtain ⟨u, hu, hsu, hyu⟩ := hlocal.mp hy
    by_cases hus : u = s
    · obtain ⟨w, hw, hws⟩ := hcoface
      refine ⟨w, hw, hws, y - x, hbase.mp (hus ▸ hyu), 0, le_rfl, ?_⟩
      rw [zero_smul, add_zero]
    · have hlt : s.card < u.card :=
        Finset.card_lt_card (Finset.ssubset_iff_subset_ne.mpr ⟨hsu, Ne.symm hus⟩)
      have hubound := hbound u hu hsu
      have hcard : s.card + 1 = u.card := by omega
      obtain ⟨w, hw, hwu⟩ := Finset.exists_eq_insert_iff.mpr ⟨hsu, hcard⟩
      have hws : insert w s ∈ K.faces := hwu.symm ▸ hu
      exact ⟨w, hw, hws, (hall ⟨w, hw, hws⟩).mp (hwu.symm ▸ hyu)⟩
  · rintro ⟨w, hw, hws, hcone⟩
    exact K.convexHull_subset_space hws ((hall ⟨w, hw, hws⟩).mpr hcone)

theorem not_pos_smul_of_eventually_mem_distinct_openSimplex (K : Geometry.SimplicialComplex ℝ E)
    {s t : Finset E} (hs : s ∈ K.faces) (ht : t ∈ K.faces) (hst : s ≠ t) {x u v : E}
    (hu : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • u ∈ Analysis.Convex.openSimplex s)
    (hv : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → x + r • v ∈ Analysis.Convex.openSimplex t) :
    ∀ c : ℝ, 0 < c → v ≠ c • u := by
  intro c hc heq
  have htend : Filter.Tendsto (fun r : ℝ => r / c) (𝓝 0) (𝓝 0) := by
    simpa only [id_eq, zero_div] using (continuous_id.div_const c).tendsto 0
  have hfalse : ∀ᶠ r : ℝ in 𝓝 0, 0 < r → False := by
    filter_upwards [hu, htend.eventually hv] with r hru hrv hr
    have hvt := hrv (div_pos hr hc)
    rw [heq, smul_smul, div_mul_cancel₀ _ hc.ne'] at hvt
    exact hst (face_eq_of_mem_openSimplex K hs ht (hru hr) hvt)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hfalse
  have hpos : 0 < ε / 2 := by positivity
  have hmem : ε / 2 ∈ ball (0 : ℝ) ε := by
    simp only [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos hpos]
    linarith
  exact hball hmem hpos

theorem halfSpace_eq_of_sub_mem {V : Type*} [AddCommGroup V] [Module ℝ V]
    (S : Submodule ℝ V) {u v : V} (huv : u - v ∈ S) :
    {x | ∃ s ∈ S, ∃ r : ℝ, 0 ≤ r ∧ x = s + r • u} =
      {x | ∃ s ∈ S, ∃ r : ℝ, 0 ≤ r ∧ x = s + r • v} := by
  ext x
  constructor
  · rintro ⟨s, hs, r, hr, rfl⟩
    refine ⟨s + r • (u - v), S.add_mem hs (S.smul_mem _ huv), r, hr, ?_⟩
    module
  · rintro ⟨s, hs, r, hr, rfl⟩
    refine ⟨s - r • (u - v), S.sub_mem hs (S.smul_mem _ huv), r, hr, ?_⟩
    module

open Classical in
theorem exists_isPLHomeomorphOn_linearize_coface_pair_sub_mem [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {s : Finset E} (hs : s ∈ K.faces)
    (hbound : ∀ t ∈ K.faces, s ⊆ t → t.card ≤ s.card + 1) {x a b : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hab : a ≠ b)
    (hpair : {w | w ∉ s ∧ insert w s ∈ K.faces} = {a, b}) (T : Submodule ℝ E)
    (hcompl : IsCompl (vectorSpan ℝ (s : Set E)) T) :
    ∃ (u : E) (h : E → E), u ∈ T ∧ u ≠ 0 ∧ IsPLHomeomorphOn h univ univ ∧ h x = 0 ∧
      (∀ y, y - x ∈ T ↔ h y ∈ T) ∧
      (∀ᶠ y in 𝓝 x, y ∈ K.space ↔ h y ∈ vectorSpan ℝ (s : Set E) ⊔ Submodule.span ℝ {u}) ∧
      ∀ y, h y - (y - x) ∈ T := by
  have ha : a ∉ s ∧ insert a s ∈ K.faces := by
    change a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces}
    rw [hpair]
    exact Set.mem_insert a _
  have hb : b ∉ s ∧ insert b s ∈ K.faces := by
    change b ∈ {w | w ∉ s ∧ insert w s ∈ K.faces}
    rw [hpair]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, or_true]
  obtain ⟨u, huT, hu, hau, hru⟩ := exists_direction_into_simplex_of_transverse_submodule hx
    (notMem_affineSpan_of_affineIndependent_insert ha.1 (K.indep ha.2)) T hcompl.sup_eq_top
  obtain ⟨v, hvT, hv, hbv, hrv⟩ := exists_direction_into_simplex_of_transverse_submodule hx
    (notMem_affineSpan_of_affineIndependent_insert hb.1 (K.indep hb.2)) T hcompl.sup_eq_top
  have hfaces : insert a s ≠ insert b s := by
    intro heq
    have hamem : a ∈ insert b s := heq ▸ Finset.mem_insert_self a s
    rcases Finset.mem_insert.mp hamem with heq | has
    · exact hab heq
    · exact ha.1 has
  have hnot := not_pos_smul_of_eventually_mem_distinct_openSimplex K ha.2 hb.2 hfaces hru hrv
  obtain ⟨F, hF, hfix, hFT, hFcone, hFdiff⟩ :=
    exists_isPLHomeomorphOn_straighten_two_halfSpaces_sub_mem
    hcompl.disjoint huT hvT hu hv hnot
  let C : E → Set E := fun d =>
    {q | ∃ z ∈ vectorSpan ℝ (s : Set E), ∃ r : ℝ, 0 ≤ r ∧ q = z + r • d}
  have hCa : C (a - x) = C u := halfSpace_eq_of_sub_mem _ hau
  have hCb : C (b - x) = C v := halfSpace_eq_of_sub_mem _ hbv
  have hlocal : ∀ᶠ y in 𝓝 x, y ∈ K.space ↔ y - x ∈ C u ∪ C v := by
    filter_upwards [eventually_mem_space_iff_mem_codimension_one_cone K hs hbound ⟨a, ha⟩ hx]
      with y hy
    constructor
    · intro hyK
      obtain ⟨w, hws, hwface, hcone⟩ := hy.mp hyK
      have hwm : w ∈ {z | z ∉ s ∧ insert z s ∈ K.faces} := ⟨hws, hwface⟩
      rw [hpair] at hwm
      rcases hwm with rfl | hwb
      · exact Or.inl (hCa ▸ hcone)
      · have hwb' : w = b := hwb
        subst w
        exact Or.inr (hCb ▸ hcone)
    · intro hyC
      apply hy.mpr
      rcases hyC with hyu | hyv
      · refine ⟨a, ha.1, ha.2, ?_⟩
        change y - x ∈ C (a - x)
        rwa [hCa]
      · refine ⟨b, hb.1, hb.2, ?_⟩
        change y - x ∈ C (b - x)
        rwa [hCb]
  have hFinj : Function.Injective F := fun p q hpq => hF.bijOn.injOn (mem_univ p) (mem_univ q) hpq
  have hmem : ∀ (P : Set E) (y : E), F y ∈ F '' P ↔ y ∈ P := by
    intro P y
    constructor
    · rintro ⟨z, hz, heq⟩
      exact hFinj heq ▸ hz
    · exact fun hy => ⟨y, hy, rfl⟩
  let h : E → E := fun y => F (y - x)
  have hh : IsPLHomeomorphOn h univ univ := by
    have hcomp := (isPLHomeomorphOn_add_const (-x)).trans hF
    apply hcomp.congr
    intro y _
    change F (y - x) = F (y + -x)
    rw [sub_eq_add_neg]
  refine ⟨u, h, huT, hu, hh, ?_, ?_, ?_, fun y => hFdiff (y - x)⟩
  · change F (x - x) = 0
    rw [sub_self]
    exact hfix (Submodule.zero_mem _)
  · intro y
    change y - x ∈ T ↔ F (y - x) ∈ T
    have hm := hmem (T : Set E) (y - x)
    rw [hFT] at hm
    exact hm.symm
  · filter_upwards [hlocal] with y hy
    change (y ∈ K.space) ↔ F (y - x) ∈ vectorSpan ℝ (s : Set E) ⊔ Submodule.span ℝ {u}
    have hFcone' : F '' (C u ∪ C v) =
        (vectorSpan ℝ (s : Set E) ⊔ Submodule.span ℝ {u} : Submodule ℝ E) := hFcone
    have hm := hmem (C u ∪ C v) (y - x)
    rw [hFcone'] at hm
    exact hy.trans hm.symm

open Classical in
theorem exists_isPLHomeomorphOn_linearize_coface_pair [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {s : Finset E} (hs : s ∈ K.faces)
    (hbound : ∀ t ∈ K.faces, s ⊆ t → t.card ≤ s.card + 1) {x a b : E}
    (hx : x ∈ Analysis.Convex.openSimplex s) (hab : a ≠ b)
    (hpair : {w | w ∉ s ∧ insert w s ∈ K.faces} = {a, b}) (T : Submodule ℝ E)
    (hcompl : IsCompl (vectorSpan ℝ (s : Set E)) T) :
    ∃ (u : E) (h : E → E), u ∈ T ∧ u ≠ 0 ∧ IsPLHomeomorphOn h univ univ ∧ h x = 0 ∧
      (∀ y, y - x ∈ T ↔ h y ∈ T) ∧
      ∀ᶠ y in 𝓝 x, y ∈ K.space ↔ h y ∈ vectorSpan ℝ (s : Set E) ⊔ Submodule.span ℝ {u} := by
  obtain ⟨u, h, huT, hu, hh, hhx, hT, hlocal, -⟩ :=
    exists_isPLHomeomorphOn_linearize_coface_pair_sub_mem K hs hbound hx hab hpair T hcompl
  exact ⟨u, h, huT, hu, hh, hhx, hT, hlocal⟩

open Classical in
theorem exists_isPLHomeomorphOn_linearize_codimension_one [FiniteDimensional ℝ E]
    (K : Geometry.SimplicialComplex ℝ E) [Finite K.faces] {n : ℕ}
    (hK : IsCombinatorialManifoldWithBoundary (n + 1) K) {s : Finset E} (hs : s ∈ K.faces)
    (hcard : s.card = n + 1) {x : E} (hx : x ∈ Analysis.Convex.openSimplex s) (T : Submodule ℝ E)
    (hcompl : IsCompl (vectorSpan ℝ (s : Set E)) T) :
    ∃ (u : E) (h : E → E), u ∈ T ∧ u ≠ 0 ∧ IsPLHomeomorphOn h univ univ ∧ h x = 0 ∧
      (∀ y, y - x ∈ T ↔ h y ∈ T) ∧
      ((∀ᶠ y in 𝓝 x, y ∈ K.space ↔ h y ∈ vectorSpan ℝ (s : Set E) ⊔ Submodule.span ℝ {u}) ∨
        ∀ᶠ y in 𝓝 x, y ∈ K.space ↔ ∃ z ∈ vectorSpan ℝ (s : Set E),
          ∃ r : ℝ, 0 ≤ r ∧ h y = z + r • u) := by
  have hbound : ∀ t ∈ K.faces, s ⊆ t → t.card ≤ s.card + 1 := by
    intro t ht _
    rw [hcard]
    exact hK.card_le K ht
  rcases hK.codimension_one_cofaces K hs hcard with ⟨a, ha⟩ | ⟨a, b, hab, habset⟩
  · have hac : a ∉ s ∧ insert a s ∈ K.faces := by
      change a ∈ {w | w ∉ s ∧ insert w s ∈ K.faces}
      rw [ha]
      exact Set.mem_singleton a
    obtain ⟨u, huT, hu, hau, _⟩ := exists_direction_into_simplex_of_transverse_submodule hx
      (notMem_affineSpan_of_affineIndependent_insert hac.1 (K.indep hac.2)) T hcompl.sup_eq_top
    let C : E → Set E := fun d =>
      {q | ∃ z ∈ vectorSpan ℝ (s : Set E), ∃ r : ℝ, 0 ≤ r ∧ q = z + r • d}
    have hCa : C (a - x) = C u := halfSpace_eq_of_sub_mem _ hau
    have hh : IsPLHomeomorphOn (fun y : E => y - x) univ univ := by
      simpa only [sub_eq_add_neg] using isPLHomeomorphOn_add_const (-x)
    refine ⟨u, fun y => y - x, huT, hu, hh, sub_self x, fun _ => Iff.rfl, Or.inr ?_⟩
    filter_upwards [eventually_mem_space_iff_mem_codimension_one_cone K hs hbound ⟨a, hac⟩ hx]
      with y hy
    change (y ∈ K.space) ↔ y - x ∈ C u
    rw [← hCa]
    constructor
    · intro hyK
      obtain ⟨w, hw, hwface, hcone⟩ := hy.mp hyK
      have hwm : w ∈ {z | z ∉ s ∧ insert z s ∈ K.faces} := ⟨hw, hwface⟩
      rw [ha] at hwm
      have hwa : w = a := hwm
      subst w
      exact hcone
    · intro hcone
      exact hy.mpr ⟨a, hac.1, hac.2, hcone⟩
  · obtain ⟨u, h, huT, hu, hh, hhx, hT, hlocal⟩ :=
      exists_isPLHomeomorphOn_linearize_coface_pair K hs hbound hx hab habset T hcompl
    exact ⟨u, h, huT, hu, hh, hhx, hT, Or.inl hlocal⟩

theorem exists_linearMap_eq_one_halfSpace {V : Type*} [AddCommGroup V] [Module ℝ V]
    (S : Submodule ℝ V) {u : V} (hu : u ∉ S) :
    ∃ ℓ : V →ₗ[ℝ] ℝ, S ≤ LinearMap.ker ℓ ∧ ℓ u = 1 ∧
      ∀ x, (∃ z ∈ S, ∃ r : ℝ, 0 ≤ r ∧ x = z + r • u) ↔
        x ∈ S ⊔ Submodule.span ℝ {u} ∧ 0 ≤ ℓ x := by
  obtain ⟨ℓ, hℓ, hℓu⟩ := LinearMap.exists_extend_of_notMem (0 : S →ₗ[ℝ] ℝ) hu 1
  have hker : S ≤ LinearMap.ker ℓ := by
    intro x hx
    exact congrArg (fun L : S →ₗ[ℝ] ℝ => L ⟨x, hx⟩) hℓ
  have heval : ∀ z ∈ S, ∀ r : ℝ, ℓ (z + r • u) = r := by
    intro z hz r
    have hz0 : ℓ z = 0 := hker hz
    rw [map_add, map_smul, hz0, hℓu, smul_eq_mul, mul_one, zero_add]
  refine ⟨ℓ, hker, hℓu, fun x => ?_⟩
  constructor
  · rintro ⟨z, hz, r, hr, rfl⟩
    refine ⟨Submodule.add_mem _ (Submodule.mem_sup_left hz)
      (Submodule.mem_sup_right (Submodule.smul_mem _ _ (Submodule.subset_span (Set.mem_singleton
        u)))), ?_⟩
    rw [heval z hz r]
    exact hr
  · rintro ⟨hx, hpos⟩
    obtain ⟨z, hz, w, hw, hzw⟩ := Submodule.mem_sup.mp hx
    obtain ⟨r, rfl⟩ := Submodule.mem_span_singleton.mp hw
    have hr : 0 ≤ r := by rwa [← hzw, heval z hz r] at hpos
    exact ⟨z, hz, r, hr, hzw.symm⟩

end DifferentialGeometry.Topology.PiecewiseLinear
