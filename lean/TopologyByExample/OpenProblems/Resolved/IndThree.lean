/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Three
public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.Helpers.DimensionGap
import TopologyByExample.OpenProblems.Resolved.Basic

/-!
# Dimensions defined by covers with two and with three members

There is a compact Hausdorff space `X` with `Ind X ≤ 2` for which Arhangel'skii's dimension
`Dind X` exceeds two. Moreover, for every `m ≥ 3` the dimension `Ind_m X`, defined by covers with
at most `m` members, exceeds two.

The space is the square with towers attached along sequences. Take the cover of the square by
three open sets of the file on partitions of the square, and three disjoint open subsets of `X`
which refine the cover of `X` obtained from it. If they are dense in the square, then their
closures have a common point `d` in the square, and there is a tower over `d` whose isolated
points of the three kinds lie in the three respective sets. So the remainder contains the arc
and all walls of this tower, and hence a copy of a compact space whose large inductive dimension
is at least two. Otherwise the remainder contains a square.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter unitInterval

namespace TopologyByExample.OpenProblems.Resolved.Walls

open Attach ClosedUnions NormalUnion SquareCuts Solutions.TbeOp1242

variable (p : Pattern) {D : Fin 3 → Set ℝ}

/-! ### The arc and the walls of a tower -/

theorem not_cut_total : ¬ Cut 2 (univ : Set (Total p.v)) := fun h ↦
  not_smallInductiveDimLe p.v p.hv (smallInductiveDimLe_of_largeInductiveDimLe
    ((largeInductiveDimLe_congr (Homeomorph.Set.univ _)).1 ((cut_succ_iff isClosed_univ).1 h)))

theorem exists_kind (hD : ∀ x i j, x ∈ D i → x ∈ D j → i = j) (i : Seqs I) :
    ∃ w : Wall D, w.val.1 = i := by
  by_cases h : ∃ s, (i.1.val.2 : ℝ) ∈ D s
  · obtain ⟨s, hs⟩ := h
    exact ⟨⟨(i, s), fun j hj h ↦ hj (hD _ _ _ h hs)⟩, rfl⟩
  · exact ⟨⟨(i, 0), fun j _ h' ↦ h ⟨j, h'⟩⟩, rfl⟩

/-- The arc and one wall for each convergent sequence, as a subset of a tower. -/
noncomputable def slab (kind : Seqs I → Wall D) (z : Total p.v) : Tower p D :=
  z.val.2.elim (base _ (limitPt p.u z.val.1)) fun q ↦ block _ (kind q.1) (wallPt p q.2)

theorem slab_base (kind : Seqs I → Wall D) (t : I) :
    slab p kind (base _ t) = base _ (limitPt p.u t) := rfl

theorem slab_block (kind : Seqs I → Wall D) (i : Seqs I) (k : Arc p.v) :
    slab p kind (block _ i k) = block _ (kind i) (wallPt p k) := rfl

theorem isClosedEmbedding_slab {kind : Seqs I → Wall D} (hk : ∀ i, (kind i).val.1 = i) :
    IsClosedEmbedding (slab p kind) := by
  classical
  have hki : Function.Injective kind := fun i j h ↦ by rw [← hk i, h, hk]
  refine Continuous.isClosedEmbedding ?_ ?_
  · refine continuous_of_blocks (continuous_arcMap p.v)
      (fun i ↦ ((continuous_block (continuous_wallMap p) (kind i)).comp (continuous_base _) :
        Continuous fun k ↦ block (wallMap p) (kind i) (wallPt p k)))
      fun t G hG ht ↦ ?_
    obtain ⟨O, E, hO, htO, hOG, hE⟩ := exists_nhds hG ht
    refine ⟨limitPt p.u ⁻¹' O, E.preimage kind hki.injOn, hO.preimage (continuous_base _), htO,
      fun s hs ↦ hOG _ hs, fun i hi k hik ↦ hE _ (fun h ↦ hi (Finset.mem_preimage.2 h)) _ ?_⟩
    change limitPt p.u (arcMap p.v (kind i).val.1 k) ∈ O
    rwa [hk]
  · intro z z' h
    rcases cases _ z with ⟨t, rfl⟩ | ⟨i, k, rfl⟩ <;>
      rcases cases _ z' with ⟨t', rfl⟩ | ⟨i', k', rfl⟩
    · exact congrArg _ (base_injective _ (base_injective (wallMap (D := D) p) h))
    · exact (block_ne_base (wallMap p) (kind i') (wallPt p k') (limitPt p.u t) h.symm).elim
    · exact (block_ne_base (wallMap p) (kind i) (wallPt p k) (limitPt p.u t') h).elim
    · have h : block (wallMap p) (kind i) (wallPt p k) =
        block (wallMap p) (kind i') (wallPt p k') := h
      cases hki (block_index _ h)
      have h' : wallPt p k = wallPt p k' :=
        block_injective (wallMap (D := D) p) (kind i) h
      exact congrArg _ (base_injective _ h')

/-- If the isolated points of the three kinds, with everything above them, lie in three open sets,
then every point of the arc and of the walls is in the closure of two of the sets. -/
theorem slab_mem_closure {V : Fin 3 → Set (Tower p D)}
    (hV : ∀ n z, proj _ z = isolatedPt p.u n → z ∈ V (p.fam n)) (kind : Seqs I → Wall D)
    (z : Total p.v) :
    ∃ f f', f ≠ f' ∧ slab p kind z ∈ closure (V f) ∧ slab p kind z ∈ closure (V f') := by
  have harc : ∀ (t : I) f, base _ (limitPt p.u t) ∈ closure (V f) := by
    intro t f
    refine mem_closure_iff.2 fun G hG ht ↦ ?_
    obtain ⟨O, E, hO, htO, -, hE⟩ := exists_nhds (hG.preimage (continuous_base _)) ht
    have hE' : ∀ᶠ n in atTop, n ∉ E := by
      rw [← Nat.cofinite_eq_atTop]
      exact E.finite_toSet.compl_mem_cofinite
    obtain ⟨n, hn, hnE⟩ := ((p.hu f O hO ⟨t, htO⟩).and_eventually hE').exists
    exact ⟨_, hE n hnE () hn.2, hn.1 ▸ hV n _ rfl⟩
  have hwall : ∀ (w : Wall D) (k : Arc p.v) f, f ≠ w.val.2 →
      block _ w (wallPt p k) ∈ closure (V f) := by
    intro w k f hf
    let Z : Set (Arc p.v) := {k | block _ w (wallPt p k) ∈ closure (V f)}
    have hZ : IsClosed Z := isClosed_closure.preimage
      ((continuous_block (continuous_wallMap p) w).comp (continuous_base _))
    have h1 : ∀ n, isolatedPt p.v n ∈ Z := by
      intro n
      refine mem_closure_iff.2 fun G hG ht ↦ ?_
      obtain ⟨O, E, -, htO, -, hE⟩ :=
        exists_nhds (hG.preimage (continuous_block (continuous_wallMap p) w)) ht
      have hE' : ∀ᶠ n in atTop, n ∉ E := by
        rw [← Nat.cofinite_eq_atTop]
        exact E.finite_toSet.compl_mem_cofinite
      obtain ⟨m, ⟨hm, hmn⟩, hmE⟩ := ((p.hj f n).and_eventually hE').exists
      refine ⟨_, hE m hmE () (show isolatedPt p.v (p.j m) ∈ O from hmn ▸ htO), ?_⟩
      have h2 : p.fam (target p w m) = f := by
        rw [fam_target, wfam, ite_eq_right (hm ▸ hf), hm]
      exact h2 ▸ hV (target p w m) _ rfl
    rcases arc_cases p.v k with ⟨s, rfl⟩ | ⟨n, rfl⟩
    · by_contra h
      obtain ⟨O, E, hO, hsO, -, hE⟩ := exists_nhds hZ.isOpen_compl (b := s) h
      have hE' : ∀ᶠ n in atTop, 2 * n + 0 ∉ E := by
        filter_upwards [eventually_ge_atTop (E.sup id + 1)] with n hn h
        have := Finset.le_sup (f := id) h
        simp only [id] at this
        omega
      obtain ⟨n, hn, hnE⟩ := ((p.hv 0 O hO ⟨s, hsO⟩).and_eventually hE').exists
      exact hE _ hnE () hn (h1 _)
    · exact h1 n
  rcases cases _ z with ⟨t, rfl⟩ | ⟨i, k, rfl⟩
  · exact ⟨0, 1, by decide, harc t 0, harc t 1⟩
  · have h : ∀ s : Fin 3, s + 1 ≠ s ∧ s + 2 ≠ s ∧ s + 1 ≠ s + 2 := by decide
    obtain ⟨h1, h2, h3⟩ := h (kind i).val.2
    exact ⟨_, _, h3, hwall _ k _ h1, hwall _ k _ h2⟩

theorem not_cut_tower (hD : ∀ x i j, x ∈ D i → x ∈ D j → i = j) {V : Fin 3 → Set (Tower p D)}
    (hVo : ∀ f, IsOpen (V f)) (hVd : ∀ f f', f ≠ f' → Disjoint (V f) (V f'))
    (hV : ∀ n z, proj _ z = isolatedPt p.u n → z ∈ V (p.fam n)) :
    ¬ Cut 2 (⋃ f, V f)ᶜ := by
  intro h
  choose kind hk using exists_kind hD
  refine not_cut_total p (cut_of_range (isClosedEmbedding_slab p hk) (h.mono ?_))
  rintro _ ⟨z, -, rfl⟩ hz
  obtain ⟨i, hi⟩ := mem_iUnion.1 hz
  obtain ⟨f, f', hff', hf, hf'⟩ := slab_mem_closure p hV kind z
  by_cases h : i = f
  · exact disjoint_left.1 ((hVd f' i fun h' ↦ hff' (h.symm.trans h'.symm)).closure_left (hVo i))
      hf' hi
  · exact disjoint_left.1 ((hVd f i (Ne.symm h)).closure_left (hVo i)) hf hi

/-! ### Squares in the remainder -/

theorem exists_path {U : Set I} (hU : IsOpen U) (hn : U.Nonempty) :
    ∃ e : I → I, Continuous e ∧ Function.Injective e ∧ ∀ t, e t ∈ U := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨x, hx⟩ := hn
  obtain ⟨a, b, hab, hs⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hW.mem_nhds hx)
  obtain ⟨y, z, hy, hyz, hz, hay, hzb⟩ : ∃ y z : ℝ, 0 ≤ y ∧ y < z ∧ z ≤ 1 ∧ a < y ∧ z < b := by
    rcases x.property.2.lt_or_eq with h | h
    · obtain ⟨z, hz, hz'⟩ := exists_between (lt_min h hab.2)
      exact ⟨x, z, x.property.1, hz, (hz'.trans_le (min_le_left _ _)).le, hab.1,
        hz'.trans_le (min_le_right _ _)⟩
    · have h1 := hab.1
      have h2 := hab.2
      rw [h] at h1 h2
      obtain ⟨y, hy, hy'⟩ := exists_between (max_lt h1 zero_lt_one)
      exact ⟨y, 1, (le_max_right _ _).trans hy.le, hy', le_rfl, (le_max_left _ _).trans_lt hy, h2⟩
  have h1 : ∀ t : I, y ≤ y + t * (z - y) ∧ y + t * (z - y) ≤ z := fun t ↦ by
    have h1 := t.property.1
    have h2 := t.property.2
    constructor <;> nlinarith
  refine ⟨fun t ↦ ⟨y + t * (z - y), hy.trans (h1 t).1, (h1 t).2.trans hz⟩, by fun_prop,
    fun t t' h ↦ ?_, fun t ↦ hs ⟨hay.trans_le (h1 t).1, (h1 t).2.trans_lt hzb⟩⟩
  have h2 : y + (t : ℝ) * (z - y) = y + t' * (z - y) := congrArg Subtype.val h
  exact Subtype.ext (mul_right_cancel₀ (sub_pos.2 hyz).ne' (add_left_cancel h2))

/-- A closed set of large inductive dimension at most one contains no open subset of the square. -/
theorem not_cut_of_open {X : Type} [TopologicalSpace X] [T2Space X] {b : Sq → X}
    (hb : Continuous b) (hbi : Function.Injective b) {O : Set Sq} (hO : IsOpen O)
    (hn : O.Nonempty) {S : Set X} (hS : ∀ x ∈ O, b x ∈ S) : ¬ Cut 2 S := by
  intro h
  obtain ⟨x, hx⟩ := hn
  obtain ⟨U, V, hU, hxU, hV, hxV, hUV⟩ := mem_nhds_prod_iff'.1 (hO.mem_nhds hx)
  obtain ⟨e, he, hei, heU⟩ := exists_path hU ⟨_, hxU⟩
  obtain ⟨e', he', hei', heV⟩ := exists_path hV ⟨_, hxV⟩
  let F : (Fin 2 → I) → X := fun t ↦ b (e (t 0), e' (t 1))
  have hF : IsClosedEmbedding F := by
    refine Continuous.isClosedEmbedding (hb.comp (by fun_prop)) fun t t' h ↦ ?_
    have h1 := hbi h
    funext i
    fin_cases i
    exacts [hei (congrArg Prod.fst h1), hei' (congrArg Prod.snd h1)]
  have h1 : Cut 2 (univ : Set (Fin 2 → I)) := cut_of_range hF (h.mono (by
    rintro _ ⟨t, -, rfl⟩
    exact hS _ (hUV ⟨heU _, heV _⟩)))
  exact DimBasic.not_coveringDimLe_one_of_square continuous_id Function.injective_id
    (DimensionGap.coveringDimLe_of_largeInductiveDimLe
      ((largeInductiveDimLe_congr (Homeomorph.Set.univ _)).1 ((cut_succ_iff isClosed_univ).1 h1)))

/-! ### The lower bound -/

theorem exists_quad {O : Set Sq} (hO : IsOpen O) {d : Sq} (hd : d ∈ closure O) :
    ∃ q, d ∈ closure (O ∩ quad d q) := by
  have h1 : Dense (({d.1}ᶜ : Set I) ×ˢ ({d.2}ᶜ : Set I)) :=
    (dense_compl_singleton _).prod (dense_compl_singleton _)
  have h2 : d ∈ closure (⋃ q, O ∩ quad d q) := by
    refine closure_mono ?_ (closure_minimal (h1.open_subset_closure_inter hO) isClosed_closure hd)
    rintro x ⟨hx, hx1, hx2⟩
    refine mem_iUnion.2 ⟨(decide (d.1 < x.1), decide (d.2 < x.2)), hx, ?_, ?_⟩
    · by_cases h : d.1 < x.1
      · simp [side, h]
      · simpa [side, h] using lt_of_le_of_ne (not_lt.1 h) hx1
    · by_cases h : d.2 < x.2
      · simp [side, h]
      · simpa [side, h] using lt_of_le_of_ne (not_lt.1 h) hx2
  rwa [closure_iUnion_of_finite, mem_iUnion] at h2

/-- Three disjoint open sets over the members of the cover of the square leave a remainder of
large inductive dimension at least two. -/
theorem not_cut_three (hD : ∀ x i j, x ∈ D i → x ∈ D j → i = j) {V : Fin 3 → Set (Three p D)}
    (hVo : ∀ f, IsOpen (V f)) (hVd : ∀ f f', f ≠ f' → Disjoint (V f) (V f'))
    (hVc : ∀ f, ∀ z ∈ V f, proj _ z ∈ cover f) : ¬ Cut 2 (⋃ f, V f)ᶜ := by
  classical
  intro hcut
  let O : Fin 3 → Set Sq := fun f ↦ base _ ⁻¹' V f
  have hO : ∀ f, IsOpen (O f) := fun f ↦ (hVo f).preimage (continuous_base _)
  by_cases hu : ∀ x, ∃ f, x ∈ closure (O f)
  · obtain ⟨d, hd⟩ := exists_triple (fun f ↦ isClosed_closure) hu fun f ↦
      closure_mono fun x hx ↦ hVc f _ hx
    choose qd hqd using fun f ↦ exists_quad (hO f) (hd f)
    choose x hx hxd using fun f ↦ mem_closure_iff_seq_limit.1 (hqd f)
    let y : ℕ → Sq := fun n ↦ x (p.fam n) n
    have hyd : Tendsto y atTop (𝓝 d) := fun U hU ↦ by
      have h : ∀ᶠ n in atTop, ∀ f, x f n ∈ U := eventually_all.2 fun f ↦ hxd f hU
      exact h.mono fun n hn ↦ hn _
    choose G E hG hyG _ hE using fun n ↦
      exists_nhds (hVo (p.fam n)) (b := y n) (hx (p.fam n) n).1
    have hc : (⋃ n, (fun l : Aim p ↦ l.2) '' (E n : Set (Aim p))).Countable :=
      countable_iUnion fun n ↦ (E n).countable_toSet.image _
    obtain ⟨ξ, hξ⟩ := (ne_univ_iff_exists_notMem _).1 fun h ↦ not_countable_univ (α := ℝ) (h ▸ hc)
    let l : Aim p := (⟨((y, d), qd), hyd, fun n ↦ (hx (p.fam n) n).2⟩, ξ)
    have hb := isClosedEmbedding_block (continuous_aimMap (D := D) p) l
    refine not_cut_tower p hD (V := fun f ↦ block (aimMap (D := D) p) l ⁻¹' V f)
      (fun f ↦ (hVo f).preimage hb.continuous) (fun f f' h ↦ (hVd f f' h).preimage _)
      (fun n z hz ↦ ?_) (cut_of_range hb (hcut.mono ?_))
    · refine hE n l (fun h ↦ hξ (mem_iUnion.2 ⟨n, l, h, rfl⟩)) z ?_
      have : aimMap p l z = y n := by
        unfold aimMap
        rw [hz]
        rfl
      rw [this]
      exact hyG n
    · rintro _ ⟨z, hz, rfl⟩ h
      obtain ⟨f, hf⟩ := mem_iUnion.1 h
      exact hz (mem_iUnion.2 ⟨f, hf⟩)
  · push Not at hu
    obtain ⟨x, hx⟩ := hu
    refine not_cut_of_open (continuous_base (aimMap (D := D) p)) (base_injective _)
      (O := ⋂ f, (closure (O f))ᶜ) (isOpen_iInter_of_finite fun f ↦ isClosed_closure.isOpen_compl)
      ⟨x, mem_iInter.2 hx⟩ (fun y hy h ↦ ?_) hcut
    obtain ⟨f, hf⟩ := mem_iUnion.1 h
    exact mem_iInter.1 hy f (subset_closure hf)

theorem not_indMLe (hD : ∀ x i j, x ∈ D i → x ∈ D j → i = j) {m : ℕ} (hm : 2 < m) :
    ¬ QagtPartQ3.IndMLe m 2 (Three p D) := by
  classical
  rintro ⟨R, hR, h0, hs⟩
  obtain ⟨r, V, hV, hVd, hVR⟩ := hs 2 univ hR 3 (fun i ↦ proj _ ⁻¹' cover i) hm
    (fun i ↦ (isOpen_cover i).preimage (continuous_proj _)) fun z _ ↦
      mem_iUnion.2 (iUnion_cover (proj _ z))
  choose c hc using fun j ↦ (hV j).2
  let V' : Fin 3 → Set (Three p D) := fun f ↦ ⋃ j ∈ {j | c j = f}, V j
  have hu : (⋃ f, V' f)ᶜ = univ \ ⋃ j, V j := by
    ext z
    simp [V']
  refine not_cut_three p hD (V := V') (fun f ↦ isOpen_biUnion fun j _ ↦ (hV j).1)
    (fun f f' hf ↦ ?_) (fun f z hz ↦ ?_) ?_
  · rw [disjoint_left]
    intro z hz hz'
    obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 hz
    obtain ⟨j', hj', hzj'⟩ := mem_iUnion₂.1 hz'
    have hjj : j ≠ j' := fun h ↦ hf (hj.symm.trans ((congrArg c h).trans hj'))
    exact disjoint_left.1 (hVd hjj) ⟨trivial, hzj⟩ ⟨trivial, hzj'⟩
  · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 hz
    exact (show c j = f from hj) ▸ hc j ⟨trivial, hzj⟩
  · rw [hu]
    exact cut_of_rank hm.le h0 hs 2 _
      (isClosed_univ.sdiff (isOpen_iUnion fun j ↦ (hV j).1)) hVR

/-- Three disjoint dense sets of real numbers. -/
noncomputable def denseSets (i : Fin 3) : Set ℝ := shift (i.val * √2)

theorem denseSets_disjoint (x : ℝ) (i j : Fin 3) (hi : x ∈ denseSets i) (hj : x ∈ denseSets j) :
    i = j := by
  obtain ⟨q, hq⟩ := hi
  obtain ⟨r, hr⟩ := hj
  by_contra h
  have h1 : ((i.val : ℚ) - j.val : ℚ) ≠ 0 := by
    rw [sub_ne_zero]
    exact fun h' ↦ h (Fin.ext (by exact_mod_cast h'))
  have h2 : Irrational ((((i.val : ℚ) - j.val : ℚ) : ℝ) * √2) := irrational_sqrt_two.ratCast_mul h1
  refine h2 ⟨r - q, ?_⟩
  dsimp only at hq hr
  push_cast
  linarith

/-- A compact Hausdorff space of large inductive dimension at most two, for which the dimensions
defined by covers with at most `m ≥ 3` members exceed two. -/
theorem exists_three : ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
    LargeInductiveDimLe 2 X ∧ ∀ m, 2 < m → ¬ QagtPartQ3.IndMLe m 2 X := by
  obtain ⟨p⟩ := exists_pattern
  exact ⟨Three p denseSets, inferInstance, instCompactSpaceThree p, instT2SpaceThree p,
    (largeInductiveDimLe_congr (Homeomorph.Set.univ _)).1 ((cut_succ_iff isClosed_univ).1
      (cut_three p fun _ ↦ dense_shift _)), fun m hm ↦ not_indMLe p denseSets_disjoint hm⟩

/-- There is a normal space with `Ind X ≤ 2` and not `Dind X ≤ 2`. -/
theorem op0348 : QagtPartQ3.ChatyrkoNormalT1SpaceLargeIndLtDind := by
  obtain ⟨X, _, _, _, h, hm⟩ := exists_three
  refine ⟨X, _, 2, inferInstance, inferInstance, h, ?_⟩
  rintro ⟨R, hR, h0, hs⟩
  exact hm 3 (by norm_num) ⟨R, hR, h0, fun k S hS r U _ ↦ hs k S hS r U⟩

/-- For no `m > 2` does `Ind X ≤ n` imply `Ind_m X ≤ n` for all spaces. -/
theorem op3663 : ¬ QagtPartQ3.ChatyrkoT0SpaceIndMLeLargeInd := by
  rintro ⟨m, hm, h⟩
  obtain ⟨X, _, _, _, hX, hX'⟩ := exists_three
  exact hX' m hm (h X 2 inferInstance hX)

end TopologyByExample.OpenProblems.Resolved.Walls
