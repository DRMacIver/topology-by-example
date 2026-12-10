/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# A metacompact non-normal Eberlein–Grothendieck space with a uniform base

This file answers two questions from the Arhangel'skii survey in Pearl (ed.), *Problems from
Topology Proceedings* (Topology Atlas, 2003), From §4.4, p. 129: "Is every EG-space having a
uniform basis metrizable? Are there metacompact nonparacompact EG-spaces?"

Let `D` be the discrete space with points `L a`, `R a` (`a : ℝ`) and `s`, and let `K` be its
one-point compactification, a compact Hausdorff space. The space `X` has points `l a`, `r b`
and `e a b` for `a ≠ b`, embedded in `C_p(K)` by sending `l a` to the indicator of `L a`,
`r b` to the indicator of `R b`, and `e a b` to the function equal to `1` at `L a` and `R b`,
to `|a - b|` at `s`, and to `0` elsewhere. In `X` every `e a b` is isolated, and the stars
`{l a} ∪ {e a b : |a - b| < ε}` (and their right-hand analogues) form local bases at the
points `l a` (and `r b`). The lefts and the rights are disjoint closed sets which cannot be
separated, since among uncountably many `a` two of them have stars of the same radius that
meet in an edge. So `X` is a Hausdorff space that is not normal, hence neither paracompact nor
metrizable. The stars with radii `1 / (n + 1)` together with the isolated points form a
uniform base, and choosing one star at each vertex gives point-finite refinements, so `X` is
metacompact.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.EgUniformBase

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-- The points of the discrete space whose one-point compactification is the compact space
of the construction. -/
inductive Coord : Type
  /-- The left coordinate attached to a real number. -/
  | L (a : ℝ)
  /-- The right coordinate attached to a real number. -/
  | R (b : ℝ)
  /-- The coordinate recording the length of an edge. -/
  | s

/-- `Coord` carries the discrete topology. -/
instance : TopologicalSpace Coord := ⊥

/-- `Coord` is discrete. -/
instance : DiscreteTopology Coord := ⟨rfl⟩

/-- The points of the space: left vertices, right vertices and edges between distinct reals. -/
inductive Pt : Type
  /-- The left vertex attached to a real number. -/
  | l (a : ℝ)
  /-- The right vertex attached to a real number. -/
  | r (b : ℝ)
  /-- The edge joining the left vertex `a` to the right vertex `b`. -/
  | e (a b : ℝ) (h : a ≠ b)

open Coord Pt

/-- The value of the function coding a point, at a coordinate of `D`. -/
noncomputable def coord : Pt → Coord → ℝ
  | l a, L a' => if a' = a then 1 else 0
  | l _, R _ => 0
  | l _, s => 0
  | r _, L _ => 0
  | r b, R b' => if b' = b then 1 else 0
  | r _, s => 0
  | e a _ _, L a' => if a' = a then 1 else 0
  | e _ b _, R b' => if b' = b then 1 else 0
  | e a b _, s => |a - b|

/-- The function on the one-point compactification coding a point (zero at infinity). -/
noncomputable def F (x : Pt) (k : OnePoint Coord) : ℝ := k.elim 0 (coord x)

/-- The coding function vanishes at the point at infinity. -/
@[simp] theorem F_infty (x : Pt) : F x OnePoint.infty = 0 := rfl

/-- At a point of `D` the coding function is given by `coord`. -/
@[simp] theorem F_coe (x : Pt) (c : Coord) : F x c = coord x c := rfl

/-- Each coding function is continuous on the one-point compactification. -/
theorem continuous_F (x : Pt) : Continuous (F x) := by
  rw [OnePoint.continuous_iff_from_discrete]
  refine tendsto_const_nhds.congr' ?_
  rw [EventuallyEq, eventually_cofinite]
  rcases x with a | b | ⟨a, b, h⟩
  · refine (toFinite {L a}).subset ?_
    rintro (c | c | _) hc <;> simp_all [coord]
  · refine (toFinite {R b}).subset ?_
    rintro (c | c | _) hc <;> simp_all [coord]
  · refine (toFinite {L a, R b, s}).subset ?_
    rintro (c | c | _) hc <;> simp_all [coord]

/-- The point of `C_p(K)` coding a point of `X`. -/
noncomputable def E (x : Pt) : CpSpace (OnePoint Coord) := ⟨F x, continuous_F x⟩

/-- The topology of `X` is induced by the coding into `K → ℝ`. -/
noncomputable instance : TopologicalSpace Pt := TopologicalSpace.induced F inferInstance

/-- Distinct points have distinct codes. -/
theorem F_injective : Injective F := by
  intro x y hxy
  have hc : ∀ c : Coord, coord x c = coord y c := fun c => congrFun hxy (c : OnePoint Coord)
  rcases x with a | b | ⟨a, b, h⟩ <;> rcases y with a' | b' | ⟨a', b', h'⟩
  all_goals first
    | (have h1 := hc (L a); have h2 := hc (R b'); simp_all [coord])
    | (have h1 := hc (L a'); have h2 := hc (R b); simp_all [coord])
    | (have h1 := hc (L a); simp_all [coord])
    | (have h1 := hc (R b); simp_all [coord])

/-- The coding into `K → ℝ` is an embedding. -/
theorem isEmbedding_F : IsEmbedding F := ⟨⟨rfl⟩, F_injective⟩

/-- The space is Hausdorff. -/
instance : T2Space Pt := isEmbedding_F.t2Space

/-- The coding into `C_p(K)` is an embedding. -/
theorem isEmbedding_E : IsEmbedding E := by
  have hval : Continuous (Subtype.val : CpSpace (OnePoint Coord) → OnePoint Coord → ℝ) :=
    continuous_subtypeVal
  have hE : Continuous E := continuous_induced_rng.2 continuous_induced_dom
  exact IsEmbedding.of_comp hE hval isEmbedding_F

/-- The space is an Eberlein–Grothendieck space. -/
theorem isEgSpace : IsEgSpace Pt :=
  ⟨OnePoint Coord, inferInstance, E, inferInstance, inferInstance, isEmbedding_E⟩

/-- Each evaluation at a point of `D` is continuous. -/
theorem continuous_coord (c : Coord) : Continuous fun x => coord x c :=
  have hF : Continuous F := continuous_induced_dom
  show Continuous fun x => F x c from (continuous_apply (c : OnePoint Coord)).comp hF

/-- The left star at `a` of radius `ε`: `l a` together with the edges `e a b`, `|a - b| < ε`. -/
def SL (a ε : ℝ) : Set Pt := {x | 1 / 2 < coord x (L a)} ∩ {x | coord x s < ε}

/-- The right star at `b` of radius `ε`: `r b` together with the edges `e a b`, `|a - b| < ε`. -/
def SR (b ε : ℝ) : Set Pt := {x | 1 / 2 < coord x (R b)} ∩ {x | coord x s < ε}

/-- Left stars are open. -/
theorem isOpen_SL (a ε : ℝ) : IsOpen (SL a ε) :=
  (isOpen_lt continuous_const (continuous_coord _)).inter
    (isOpen_lt (continuous_coord _) continuous_const)

/-- Right stars are open. -/
theorem isOpen_SR (b ε : ℝ) : IsOpen (SR b ε) :=
  (isOpen_lt continuous_const (continuous_coord _)).inter
    (isOpen_lt (continuous_coord _) continuous_const)

/-- Every edge is an isolated point. -/
theorem isOpen_singleton_e (a b : ℝ) (h : a ≠ b) : IsOpen ({e a b h} : Set Pt) := by
  have : ({e a b h} : Set Pt) = {x | 1 / 2 < coord x (L a)} ∩ {x | 1 / 2 < coord x (R b)} := by
    ext (a' | b' | ⟨a', b', h'⟩) <;> simp [coord]
    split_ifs <;> grind
  rw [this]
  exact (isOpen_lt continuous_const (continuous_coord _)).inter
    (isOpen_lt continuous_const (continuous_coord _))

/-- A left vertex lies in a left star exactly when it is its centre. -/
theorem mem_SL_l {a a' ε : ℝ} : l a' ∈ SL a ε ↔ a' = a ∧ 0 < ε := by
  simp only [SL, mem_inter_iff, mem_ofPred_eq, coord]; split_ifs <;> norm_num <;> grind

/-- No right vertex lies in a left star. -/
theorem r_notMem_SL {a b ε : ℝ} : r b ∉ SL a ε := by simp [SL, coord]

/-- An edge lies in a left star when it starts at the centre and is short enough. -/
theorem mem_SL_e {a a' b ε : ℝ} {h : a' ≠ b} : e a' b h ∈ SL a ε ↔ a' = a ∧ |a' - b| < ε := by
  simp only [SL, mem_inter_iff, mem_ofPred_eq, coord]; split_ifs <;> norm_num <;> grind

/-- A right vertex lies in a right star exactly when it is its centre. -/
theorem mem_SR_r {b b' ε : ℝ} : r b' ∈ SR b ε ↔ b' = b ∧ 0 < ε := by
  simp only [SR, mem_inter_iff, mem_ofPred_eq, coord]; split_ifs <;> norm_num <;> grind

/-- No left vertex lies in a right star. -/
theorem l_notMem_SR {a b ε : ℝ} : l a ∉ SR b ε := by simp [SR, coord]

/-- An edge lies in a right star when it ends at the centre and is short enough. -/
theorem mem_SR_e {a b b' ε : ℝ} {h : a ≠ b'} : e a b' h ∈ SR b ε ↔ b' = b ∧ |a - b'| < ε := by
  simp only [SR, mem_inter_iff, mem_ofPred_eq, coord]; split_ifs <;> norm_num <;> grind

/-- Left stars increase with the radius. -/
theorem SL_mono {a δ ε : ℝ} (h : δ ≤ ε) : SL a δ ⊆ SL a ε :=
  inter_subset_inter_right _ fun _ hx => lt_of_lt_of_le hx h

/-- Right stars increase with the radius. -/
theorem SR_mono {b δ ε : ℝ} (h : δ ≤ ε) : SR b δ ⊆ SR b ε :=
  inter_subset_inter_right _ fun _ hx => lt_of_lt_of_le hx h

/-- The left stars form a local base at each left vertex. -/
theorem exists_SL_subset {a : ℝ} {W : Set Pt} (hW : W ∈ 𝓝 (l a)) : ∃ ε > 0, SL a ε ⊆ W := by
  rw [nhds_induced, mem_comap] at hW
  obtain ⟨t, ht, htW⟩ := hW
  rw [nhds_pi, Filter.mem_pi] at ht
  obtain ⟨I, hI, u, hu, hIu⟩ := ht
  obtain ⟨δ, hδ, hδu⟩ := Metric.mem_nhds_iff.1 (hu (s : OnePoint Coord))
  set B : Set ℝ := (fun b : ℝ => ((R b : Coord) : OnePoint Coord)) ⁻¹' I
  have hB : B.Finite := hI.preimage fun x _ y _ hxy => by simpa using hxy
  obtain ⟨ε', hε', hball⟩ :=
    Metric.isOpen_iff.1 (hB.sdiff (t := {a})).isClosed.isOpen_compl a (by simp)
  refine ⟨min δ ε', lt_min hδ hε', ?_⟩
  rintro (a' | b' | ⟨a', b', h⟩) hx
  · obtain ⟨rfl, -⟩ := mem_SL_l.1 hx
    exact htW (hIu fun k _ => mem_of_mem_nhds (hu k))
  · exact absurd hx r_notMem_SL
  · obtain ⟨rfl, hab⟩ := mem_SL_e.1 hx
    refine htW (hIu fun k hk => ?_)
    cases k with
    | infty => exact mem_of_mem_nhds (hu OnePoint.infty)
    | coe c =>
    rcases c with c | c | _
    · have h1 : F (e a' b' h) (L c) = F (l a') (L c) := by simp [coord]
      rw [h1]
      exact mem_of_mem_nhds (hu _)
    · by_cases hc : c = b'
      · subst hc
        refine absurd (⟨hk, fun h' => h h'.symm⟩ : c ∈ B \ {a'}) (hball ?_)
        rw [Metric.mem_ball, Real.dist_eq, abs_sub_comm]
        exact lt_of_lt_of_le hab (min_le_right _ _)
      · have h1 : F (e a' b' h) (R c) = F (l a') (R c) := by simp [coord, hc]
        rw [h1]
        exact mem_of_mem_nhds (hu _)
    · apply hδu
      simp only [F_coe, coord, Metric.mem_ball, Real.dist_eq, sub_zero, abs_abs]
      exact lt_of_lt_of_le hab (min_le_left _ _)

/-- The right stars form a local base at each right vertex. -/
theorem exists_SR_subset {b : ℝ} {W : Set Pt} (hW : W ∈ 𝓝 (r b)) : ∃ ε > 0, SR b ε ⊆ W := by
  rw [nhds_induced, mem_comap] at hW
  obtain ⟨t, ht, htW⟩ := hW
  rw [nhds_pi, Filter.mem_pi] at ht
  obtain ⟨I, hI, u, hu, hIu⟩ := ht
  obtain ⟨δ, hδ, hδu⟩ := Metric.mem_nhds_iff.1 (hu (s : OnePoint Coord))
  set A : Set ℝ := (fun a : ℝ => ((L a : Coord) : OnePoint Coord)) ⁻¹' I
  have hA : A.Finite := hI.preimage fun x _ y _ hxy => by simpa using hxy
  obtain ⟨ε', hε', hball⟩ :=
    Metric.isOpen_iff.1 (hA.sdiff (t := {b})).isClosed.isOpen_compl b (by simp)
  refine ⟨min δ ε', lt_min hδ hε', ?_⟩
  rintro (a' | b' | ⟨a', b', h⟩) hx
  · exact absurd hx l_notMem_SR
  · obtain ⟨rfl, -⟩ := mem_SR_r.1 hx
    exact htW (hIu fun k _ => mem_of_mem_nhds (hu k))
  · obtain ⟨rfl, hab⟩ := mem_SR_e.1 hx
    refine htW (hIu fun k hk => ?_)
    cases k with
    | infty => exact mem_of_mem_nhds (hu OnePoint.infty)
    | coe c =>
    rcases c with c | c | _
    · by_cases hc : c = a'
      · subst hc
        refine absurd (⟨hk, h⟩ : c ∈ A \ {b'}) (hball ?_)
        rw [Metric.mem_ball, Real.dist_eq]
        exact lt_of_lt_of_le hab (min_le_right _ _)
      · have h1 : F (e a' b' h) (L c) = F (r b') (L c) := by simp [coord, hc]
        rw [h1]
        exact mem_of_mem_nhds (hu _)
    · have h1 : F (e a' b' h) (R c) = F (r b') (R c) := by simp [coord]
      rw [h1]
      exact mem_of_mem_nhds (hu _)
    · apply hδu
      simp only [F_coe, coord, Metric.mem_ball, Real.dist_eq, sub_zero, abs_abs]
      exact lt_of_lt_of_le hab (min_le_left _ _)

/-- The set of left vertices is closed. -/
theorem isClosed_lefts : IsClosed (range l) := by
  have : (range l)ᶜ = ⋃ b, {x | 1 / 2 < coord x (R b)} := by
    ext (a | b | ⟨a, b, h⟩)
    · simp [coord]
    · simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_false, not_false_eq_true,
        mem_iUnion, true_iff]
      exact ⟨b, by norm_num [coord]⟩
    · simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_false, not_false_eq_true,
        mem_iUnion, true_iff]
      exact ⟨b, by norm_num [coord]⟩
  rw [← isOpen_compl_iff, this]
  exact isOpen_iUnion fun _ => isOpen_lt continuous_const (continuous_coord _)

/-- The set of right vertices is closed. -/
theorem isClosed_rights : IsClosed (range r) := by
  have : (range r)ᶜ = ⋃ a, {x | 1 / 2 < coord x (L a)} := by
    ext (a | b | ⟨a, b, h⟩)
    · simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_false, not_false_eq_true,
        mem_iUnion, true_iff]
      exact ⟨a, by norm_num [coord]⟩
    · simp [coord]
    · simp only [mem_compl_iff, mem_range, reduceCtorEq, exists_false, not_false_eq_true,
        mem_iUnion, true_iff]
      exact ⟨a, by norm_num [coord]⟩
  rw [← isOpen_compl_iff, this]
  exact isOpen_iUnion fun _ => isOpen_lt continuous_const (continuous_coord _)

/-- The space is not normal: the lefts and the rights cannot be separated. -/
theorem not_normalSpace : ¬ NormalSpace Pt := by
  intro hN
  have hdisj : Disjoint (range l) (range r) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, rfl⟩ ⟨b, hb⟩
    exact Pt.noConfusion hb
  obtain ⟨G, H, hG, hH, hlG, hrH, hGH⟩ := hN.normal _ _ isClosed_lefts isClosed_rights hdisj
  have hn : ∀ a, ∃ n : ℕ, SL a (1 / ((n : ℝ) + 1)) ⊆ G ∧ SR a (1 / ((n : ℝ) + 1)) ⊆ H := by
    intro a
    obtain ⟨ε, hε, h1⟩ := exists_SL_subset (hG.mem_nhds (hlG ⟨a, rfl⟩))
    obtain ⟨ε', hε', h2⟩ := exists_SR_subset (hH.mem_nhds (hrH ⟨a, rfl⟩))
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min hε hε')
    exact ⟨n, (SL_mono (hn.le.trans (min_le_left _ _))).trans h1,
      (SR_mono (hn.le.trans (min_le_right _ _))).trans h2⟩
  choose N hN using hn
  have hni : ¬ Injective fun a : ℝ => (N a, ⌊((N a : ℝ) + 1) * a⌋) := fun hinj =>
    not_countable_univ (α := ℝ) (countable_univ_iff.2 hinj.countable)
  simp only [Injective, Prod.mk.injEq, not_forall] at hni
  obtain ⟨a, b, ⟨hab, hfl⟩, hne⟩ := hni
  rw [hab] at hfl
  have hpos : (0 : ℝ) < (N b : ℝ) + 1 := by positivity
  have hlt := Int.abs_sub_lt_one_of_floor_eq_floor hfl
  rw [← mul_sub, abs_mul, abs_of_pos hpos] at hlt
  have key : |a - b| < 1 / ((N b : ℝ) + 1) := by
    rw [lt_div_iff₀ hpos]
    linarith
  have h1 : e a b hne ∈ G := (hN a).1 (mem_SL_e.2 ⟨rfl, hab ▸ key⟩)
  have h2 : e a b hne ∈ H := (hN b).2 (mem_SR_e.2 ⟨rfl, key⟩)
  exact Set.disjoint_left.1 hGH h1 h2

/-- The space is not paracompact. -/
theorem not_paracompactSpace : ¬ ParacompactSpace Pt := fun _ =>
  not_normalSpace inferInstance

/-- The space is not metrizable. -/
theorem not_metrizableSpace : ¬ TopologicalSpace.MetrizableSpace Pt := fun _ =>
  not_normalSpace inferInstance

/-- The space is metacompact: one star inside a member of the cover at each vertex, together
with the isolated edges, is a point-finite open refinement. -/
theorem metacompactSpace : MetacompactSpace Pt := by
  refine ⟨fun U hUo hU => ?_⟩
  have hmem : ∀ x, ∃ u ∈ U, x ∈ u := fun x => by
    have : x ∈ ⋃₀ U := hU ▸ mem_univ x
    simpa using this
  have hL : ∀ a, ∃ ε > 0, ∃ u ∈ U, SL a ε ⊆ u := fun a => by
    obtain ⟨u, hu, hau⟩ := hmem (l a)
    obtain ⟨ε, hε, h⟩ := exists_SL_subset ((hUo u hu).mem_nhds hau)
    exact ⟨ε, hε, u, hu, h⟩
  have hR : ∀ b, ∃ ε > 0, ∃ u ∈ U, SR b ε ⊆ u := fun b => by
    obtain ⟨u, hu, hbu⟩ := hmem (r b)
    obtain ⟨ε, hε, h⟩ := exists_SR_subset ((hUo u hu).mem_nhds hbu)
    exact ⟨ε, hε, u, hu, h⟩
  choose εL hεL uL huL hsubL using hL
  choose εR hεR uR huR hsubR using hR
  let V : Set (Set Pt) := {v | (∃ a, v = SL a (εL a)) ∨ (∃ b, v = SR b (εR b)) ∨
    ∃ a b h, v = ({e a b h} : Set Pt)}
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro v (⟨a, rfl⟩ | ⟨b, rfl⟩ | ⟨a, b, h, rfl⟩)
    exacts [isOpen_SL _ _, isOpen_SR _ _, isOpen_singleton_e a b h]
  · refine eq_univ_of_forall fun x => ?_
    rcases x with a | b | ⟨a, b, h⟩
    · exact ⟨_, Or.inl ⟨a, rfl⟩, mem_SL_l.2 ⟨rfl, hεL a⟩⟩
    · exact ⟨_, Or.inr (Or.inl ⟨b, rfl⟩), mem_SR_r.2 ⟨rfl, hεR b⟩⟩
    · exact ⟨_, Or.inr (Or.inr ⟨a, b, h, rfl⟩), rfl⟩
  · intro x
    have key : ∃ S : Set (Set Pt), S.Finite ∧ ∀ v ∈ V, x ∈ v → v ∈ S := by
      rcases x with a | b | ⟨a, b, h⟩
      · refine ⟨{SL a (εL a)}, toFinite _, ?_⟩
        rintro v (⟨a', rfl⟩ | ⟨b', rfl⟩ | ⟨a', b', h', rfl⟩) hx
        · obtain ⟨rfl, -⟩ := mem_SL_l.1 hx
          exact rfl
        · exact absurd hx l_notMem_SR
        · simp at hx
      · refine ⟨{SR b (εR b)}, toFinite _, ?_⟩
        rintro v (⟨a', rfl⟩ | ⟨b', rfl⟩ | ⟨a', b', h', rfl⟩) hx
        · exact absurd hx r_notMem_SL
        · obtain ⟨rfl, -⟩ := mem_SR_r.1 hx
          exact rfl
        · simp at hx
      · refine ⟨{SL a (εL a), SR b (εR b), ({e a b h} : Set Pt)}, toFinite _, ?_⟩
        rintro v (⟨a', rfl⟩ | ⟨b', rfl⟩ | ⟨a', b', h', rfl⟩) hx
        · obtain ⟨rfl, -⟩ := mem_SL_e.1 hx
          exact Or.inl rfl
        · obtain ⟨rfl, -⟩ := mem_SR_e.1 hx
          exact Or.inr (Or.inl rfl)
        · obtain ⟨rfl, rfl⟩ : a = a' ∧ b = b' := by simpa using hx
          exact Or.inr (Or.inr rfl)
    obtain ⟨S, hS, hSV⟩ := key
    refine (hS.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨v, hv⟩ hx
    exact hSV v hv hx
  · rintro v (⟨a, rfl⟩ | ⟨b, rfl⟩ | ⟨a, b, h, rfl⟩)
    · exact ⟨uL a, huL a, hsubL a⟩
    · exact ⟨uR b, huR b, hsubR b⟩
    · obtain ⟨u, hu, hx⟩ := hmem (e a b h)
      exact ⟨u, hu, singleton_subset_iff.2 hx⟩

/-- The base of stars of radii `1 / (n + 1)` and isolated edges. -/
def base : Set (Set Pt) :=
  {v | (∃ a, ∃ n : ℕ, v = SL a (1 / ((n : ℝ) + 1))) ∨
    (∃ b, ∃ n : ℕ, v = SR b (1 / ((n : ℝ) + 1))) ∨ ∃ a b h, v = ({e a b h} : Set Pt)}

/-- Only finitely many of the radii `1 / (n + 1)` are at least a given `ε > 0`. -/
theorem finite_not_lt {ε : ℝ} (hε : 0 < ε) : {n : ℕ | ¬ 1 / ((n : ℝ) + 1) < ε}.Finite := by
  have := tendsto_one_div_add_atTop_nhds_zero_nat.eventually (Iio_mem_nhds hε)
  rwa [← Nat.cofinite_eq_atTop, eventually_cofinite] at this

/-- The stars of radii `1 / (n + 1)` and the isolated edges form a base. -/
theorem isTopologicalBasis_base : TopologicalSpace.IsTopologicalBasis base := by
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro v (⟨a, n, rfl⟩ | ⟨b, n, rfl⟩ | ⟨a, b, h, rfl⟩)
    exacts [isOpen_SL _ _, isOpen_SR _ _, isOpen_singleton_e a b h]
  · rintro (a | b | ⟨a, b, h⟩) W hx hW
    · obtain ⟨ε, hε, hεW⟩ := exists_SL_subset (hW.mem_nhds hx)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      exact ⟨_, Or.inl ⟨a, n, rfl⟩, mem_SL_l.2 ⟨rfl, by positivity⟩,
        (SL_mono hn.le).trans hεW⟩
    · obtain ⟨ε, hε, hεW⟩ := exists_SR_subset (hW.mem_nhds hx)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      exact ⟨_, Or.inr (Or.inl ⟨b, n, rfl⟩), mem_SR_r.2 ⟨rfl, by positivity⟩,
        (SR_mono hn.le).trans hεW⟩
    · exact ⟨_, Or.inr (Or.inr ⟨a, b, h, rfl⟩), rfl, singleton_subset_iff.2 hx⟩

/-- The space has a uniform base. -/
theorem hasUniformBase : HasUniformBase Pt := by
  refine ⟨base, isTopologicalBasis_base, ?_⟩
  rintro (a | b | ⟨a, b, h⟩) W hW hx
  · obtain ⟨ε, hε, hεW⟩ := exists_SL_subset (hW.mem_nhds hx)
    refine ((finite_not_lt hε).image fun n : ℕ => SL a (1 / ((n : ℝ) + 1))).subset ?_
    rintro v ⟨⟨a', n, rfl⟩ | ⟨b', n, rfl⟩ | ⟨a', b', h', rfl⟩, hxv, hvW⟩
    · obtain ⟨rfl, -⟩ := mem_SL_l.1 hxv
      exact ⟨n, fun hn => hvW ((SL_mono hn.le).trans hεW), rfl⟩
    · exact absurd hxv l_notMem_SR
    · simp at hxv
  · obtain ⟨ε, hε, hεW⟩ := exists_SR_subset (hW.mem_nhds hx)
    refine ((finite_not_lt hε).image fun n : ℕ => SR b (1 / ((n : ℝ) + 1))).subset ?_
    rintro v ⟨⟨a', n, rfl⟩ | ⟨b', n, rfl⟩ | ⟨a', b', h', rfl⟩, hxv, hvW⟩
    · exact absurd hxv r_notMem_SL
    · obtain ⟨rfl, -⟩ := mem_SR_r.1 hxv
      exact ⟨n, fun hn => hvW ((SR_mono hn.le).trans hεW), rfl⟩
    · simp at hxv
  · have hδ : 0 < |a - b| := abs_sub_pos.2 h
    refine ((((finite_singleton ({e a b h} : Set Pt)).union
      ((finite_not_lt hδ).image fun n : ℕ => SL a (1 / ((n : ℝ) + 1)))).union
      ((finite_not_lt hδ).image fun n : ℕ => SR b (1 / ((n : ℝ) + 1)))).subset ?_)
    rintro v ⟨⟨a', n, rfl⟩ | ⟨b', n, rfl⟩ | ⟨a', b', h', rfl⟩, hxv, -⟩
    · obtain ⟨rfl, hlt⟩ := mem_SL_e.1 hxv
      exact Or.inl (Or.inr ⟨n, not_lt.2 hlt.le, rfl⟩)
    · obtain ⟨rfl, hlt⟩ := mem_SR_e.1 hxv
      exact Or.inr ⟨n, not_lt.2 hlt.le, rfl⟩
    · obtain ⟨rfl, rfl⟩ : a = a' ∧ b = b' := by simpa using hxv
      exact Or.inl (Or.inl rfl)

end TopologyByExample.OpenProblems.Solutions.EgUniformBase
