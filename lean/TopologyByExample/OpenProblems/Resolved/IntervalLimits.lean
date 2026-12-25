/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Tactic

/-!
# Inverse limits of arcs with open bonding maps

Basic facts on the inverse limit of a sequence of open surjections of the unit interval: the
projections are open and onto, and real functions on the limit are uniformly close to functions
which factor through a projection. Open maps between compact Hausdorff spaces are confluent, and a
map into the inverse limit whose coordinates are uniform limits of open maps is confluent.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.IntervalLimits

/-- The inverse limit of a sequence of self-maps of the unit interval. -/
public abbrev Lim (a : ℕ → unitInterval → unitInterval) : Type :=
  {x : ℕ → unitInterval // ∀ n, a n (x (n + 1)) = x n}

variable {a : ℕ → unitInterval → unitInterval}

/-- The composite bonding map from stage `i + k` to stage `i`. -/
@[expose] public def dn (a : ℕ → unitInterval → unitInterval) (i : ℕ) :
    ℕ → unitInterval → unitInterval
  | 0 => id
  | k + 1 => dn a i k ∘ a (i + k)

public theorem continuous_dn (ha : ∀ n, Continuous (a n)) (i k : ℕ) : Continuous (dn a i k) := by
  induction k with
  | zero => exact continuous_id
  | succ k ih => exact ih.comp (ha _)

public theorem dn_apply (x : Lim a) (i k : ℕ) : dn a i k (x.val (i + k)) = x.val i := by
  induction k with
  | zero => rfl
  | succ k ih => exact (congrArg (dn a i k) (x.property (i + k))).trans ih

public theorem dn_apply_of_le (x : Lim a) {i m : ℕ} (h : i ≤ m) :
    dn a i (m - i) (x.val m) = x.val i := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  rw [Nat.add_sub_cancel_left]; exact dn_apply x i k

/-- Points of the limit which agree at one stage agree at all earlier stages. -/
public theorem agree {x y : Lim a} {i m : ℕ} (h : i ≤ m) (hxy : x.val m = y.val m) :
    x.val i = y.val i := by
  rw [← dn_apply_of_le x h, ← dn_apply_of_le y h, hxy]

public theorem isClosed_lim (ha : ∀ n, Continuous (a n)) :
    IsClosed {x : ℕ → unitInterval | ∀ n, a n (x (n + 1)) = x n} := by
  simp only [ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq ((ha n).comp (continuous_apply _)) (continuous_apply _)

public theorem compactSpace_lim (ha : ∀ n, Continuous (a n)) : CompactSpace (Lim a) :=
  isCompact_iff_compactSpace.1 (isClosed_lim ha).isCompact

/-- The projections of the inverse limit are onto. -/
public theorem surjective_proj (ha : ∀ n, Surjective (a n)) (N : ℕ) :
    Surjective fun x : Lim a ↦ x.val N := by
  induction N generalizing a with
  | zero =>
    intro t
    choose s hs using ha
    exact ⟨⟨fun n ↦ Nat.rec t (fun n y ↦ s n y) n, fun n ↦ hs n _⟩, rfl⟩
  | succ N ih =>
    intro t
    obtain ⟨x, hx⟩ := ih (a := fun n ↦ a (n + 1)) (fun n ↦ ha _) t
    refine ⟨⟨fun n ↦ Nat.casesOn n (a 0 (x.val 0)) x.val, fun n ↦ ?_⟩, hx⟩
    cases n with
    | zero => rfl
    | succ n => exact x.property n

private theorem isOpen_image_preimage (ha : ∀ n, IsOpenMap (a n)) (hs : ∀ n, Surjective (a n))
    (N k : ℕ) : ∀ V : Set unitInterval, IsOpen V →
      IsOpen ((fun x : Lim a ↦ x.val N) '' {x | x.val (N + k) ∈ V}) := by
  induction k with
  | zero =>
    intro V hV
    have : (fun x : Lim a ↦ x.val N) '' {x | x.val (N + 0) ∈ V} = V :=
      image_preimage_eq V (surjective_proj hs N)
    rwa [this]
  | succ k ih =>
    intro V hV
    have : (fun x : Lim a ↦ x.val N) '' {x | x.val (N + (k + 1)) ∈ V} =
        (fun x : Lim a ↦ x.val N) '' {x | x.val (N + k) ∈ a (N + k) '' V} := by
      ext t
      constructor
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x, ⟨_, hx, x.property _⟩, rfl⟩
      · rintro ⟨x, ⟨v, hv, hvx⟩, rfl⟩
        obtain ⟨y, hy⟩ := surjective_proj hs (N + (k + 1)) v
        have hy : y.val (N + k + 1) = v := hy
        refine ⟨y, ?_, agree (Nat.le_add_right N k) ?_⟩
        · change y.val (N + k + 1) ∈ V; rwa [hy]
        · rw [← y.property, hy, hvx]
    rw [this]
    exact ih _ (ha _ _ hV)

/-- The projections of an inverse limit with open bonding surjections are open. -/
public theorem isOpenMap_proj (hc : ∀ n, Continuous (a n)) (ha : ∀ n, IsOpenMap (a n))
    (hs : ∀ n, Surjective (a n)) (N : ℕ) : IsOpenMap fun x : Lim a ↦ x.val N := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, hF⟩ := isOpen_pi_iff.1 hW x.val hx
  let k := F.sup id
  let V : Set unitInterval := ⋂ i ∈ F, dn a i (N + k - i) ⁻¹' u i
  have hle {i : ℕ} (hi : i ∈ F) : i ≤ N + k := (Finset.le_sup (f := id) hi).trans (by simp [k])
  have hV : IsOpen V := isOpen_biInter_finset fun i hi ↦ (hu i hi).1.preimage (continuous_dn hc _ _)
  refine mem_of_superset ((isOpen_image_preimage ha hs N k V hV).mem_nhds ⟨x, ?_, rfl⟩) ?_
  · refine mem_iInter₂.2 fun i hi ↦ ?_
    change dn a i (N + k - i) (x.val (N + k)) ∈ u i
    rw [dn_apply_of_le x (hle hi)]; exact (hu i hi).2
  · refine image_mono fun y hy ↦ hF fun i hi ↦ ?_
    have : dn a i (N + k - i) (y.val (N + k)) ∈ u i := mem_iInter₂.1 hy i hi
    rwa [dn_apply_of_le y (hle hi)] at this

/-- Points which agree with `y` at later and later stages converge to `y`. -/
public theorem tendsto_of_agree {y : Lim a} {b : ℕ → Lim a} (h : ∀ i, (b i).val i = y.val i) :
    Tendsto b atTop (𝓝 y) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro n
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop n] with i hi
  exact (agree hi (h i)).symm

/-- Continuous functions on the inverse limit are uniformly close to functions which factor through
a projection. -/
public theorem exists_factor (hc : ∀ n, Continuous (a n)) {φ : Lim a → unitInterval}
    (hφ : Continuous φ) {η : ℝ} (hη : 0 < η) :
    ∃ (N : ℕ) (h : unitInterval → unitInterval), Continuous h ∧
      ∀ x : Lim a, dist (h (x.val N)) (φ x) < η := by
  obtain ⟨Φ, hΦ⟩ := ContinuousMap.exists_restrict_eq (isClosed_lim hc) ⟨φ, hφ⟩
  have hΦ' (x : Lim a) : Φ x.val = φ x := DFunLike.congr_fun hΦ x
  obtain ⟨N, hN⟩ : ∃ N, ∀ x y : ℕ → unitInterval, (∀ n ≤ N, x n = y n) → dist (Φ x) (Φ y) < η := by
    by_contra! h
    choose x y hxy hd using h
    let U : Ultrafilter ℕ := hyperfilter ℕ
    have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
    obtain ⟨p, -, hp⟩ := isCompact_univ.ultrafilter_le_nhds (U.map x) (by simp)
    have hp : Tendsto x U (𝓝 p) := hp
    have hq : Tendsto y U (𝓝 p) := by
      rw [tendsto_pi_nhds] at hp ⊢
      intro n
      refine (hp n).congr' (hU ?_)
      filter_upwards [eventually_ge_atTop n] with i hi
      exact hxy i n hi
    have h0 := ((Φ.continuous.tendsto p).comp hp).dist ((Φ.continuous.tendsto p).comp hq)
    rw [dist_self] at h0
    obtain ⟨i, hi⟩ := (h0.eventually (gt_mem_nhds hη)).exists
    exact absurd hi (not_lt.2 (hd i))
  refine ⟨N, fun t ↦ Φ fun n ↦ if n ≤ N then dn a n (N - n) t else 0, ?_, fun x ↦ ?_⟩
  · refine Φ.continuous.comp (continuous_pi fun n ↦ ?_)
    split_ifs
    · exact continuous_dn hc _ _
    · exact continuous_const
  · rw [← hΦ']
    refine hN _ _ fun n hn ↦ ?_
    rw [ite_eq_left hn]; exact dn_apply_of_le x hn

/-! ### Confluent maps -/

/-- An open map from a compact space to a Hausdorff space lifts subcontinua through each point. -/
public theorem exists_lift_of_isOpenMap {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace X] [T2Space X] [T2Space Y] {f : X → Y} (hf : Continuous f) (ho : IsOpenMap f)
    {Q : Set Y} (hQ : IsClosed Q) (hQc : IsPreconnected Q) {x : X} (hx : f x ∈ Q) :
    ∃ C ⊆ f ⁻¹' Q, x ∈ C ∧ IsConnected C ∧ f '' C = Q := by
  let F : Set X := f ⁻¹' Q
  have hF : IsClosed F := hQ.preimage hf
  have : CompactSpace F := isCompact_iff_compactSpace.1 hF.isCompact
  let g : F → Q := Q.restrictPreimage f
  have hg : Continuous g := hf.restrictPreimage
  have hgo : IsOpenMap g := ho.restrictPreimage Q
  have : PreconnectedSpace Q := isPreconnected_iff_preconnectedSpace.1 hQc
  let x' : F := ⟨x, hx⟩
  refine ⟨Subtype.val '' connectedComponent x', by rintro _ ⟨z, -, rfl⟩; exact z.property,
    ⟨x', mem_connectedComponent, rfl⟩,
    isConnected_connectedComponent.image _ continuous_subtypeVal.continuousOn, ?_⟩
  refine subset_antisymm (by rintro _ ⟨_, ⟨z, -, rfl⟩, rfl⟩; exact z.property) fun y hy ↦ ?_
  by_contra hne
  have hsub : connectedComponent x' ⊆ (g ⁻¹' {⟨y, hy⟩})ᶜ := fun z hz hz' ↦
    hne ⟨z, ⟨z, hz, rfl⟩, congrArg Subtype.val hz'⟩
  rw [connectedComponent_eq_iInter_isClopen] at hsub
  have hO : IsOpen (g ⁻¹' {⟨y, hy⟩})ᶜ := (isClosed_singleton.preimage hg).isOpen_compl
  have : Nonempty {s : Set F // IsClopen s ∧ x' ∈ s} := ⟨⟨univ, isClopen_univ, mem_univ _⟩⟩
  obtain ⟨⟨H, hH, hxH⟩, hHO⟩ := exists_subset_nhds_of_isCompact'
    (V := fun s : {s : Set F // IsClopen s ∧ x' ∈ s} ↦ s.val)
    (fun s t ↦ ⟨⟨s.val ∩ t.val, s.property.left.inter t.property.left, s.property.right,
      t.property.right⟩, inter_subset_left, inter_subset_right⟩)
    (fun s ↦ s.property.left.isClosed.isCompact) (fun s ↦ s.property.left.isClosed)
    (hO.mem_nhdsSet.2 hsub)
  have hcl : IsClopen (g '' H) := ⟨(hH.isClosed.isCompact.image hg).isClosed, hgo _ hH.isOpen⟩
  have huniv := hcl.eq_univ ⟨g x', x', hxH, rfl⟩
  obtain ⟨z, hz, hz'⟩ : (⟨y, hy⟩ : Q) ∈ g '' H := huniv ▸ mem_univ _
  exact hHO hz hz'

/-- A map which is a uniform limit of open maps lifts subintervals through each point. -/
public theorem exists_lift_of_limit {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {φ : X → unitInterval} (hφ : Continuous φ) {ψ : ℕ → X → unitInterval}
    (hψ : ∀ i, Continuous (ψ i)) (hψo : ∀ i, IsOpenMap (ψ i))
    (hlim : ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ i ≥ N, ∀ x, dist (ψ i x) (φ x) < ε)
    {Q : Set unitInterval} (hQ : IsCompact Q) (hQc : IsConnected Q) {x : X} (hx : φ x ∈ Q) :
    ∃ C ⊆ φ ⁻¹' Q, x ∈ C ∧ IsConnected C ∧ φ '' C = Q := by
  let U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  obtain ⟨c, d, rfl⟩ : ∃ c d, Q = Icc c d := ⟨_, _, eq_Icc_of_connected_compact hQc hQ⟩
  let δ (i : ℕ) : ℝ := dist (ψ i x) (φ x)
  let J (i : ℕ) : Set unitInterval := {t | (c : ℝ) - δ i ≤ t ∧ (t : ℝ) ≤ d + δ i}
  have hJc (i : ℕ) : IsClosed (J i) :=
    (isClosed_le continuous_const continuous_subtypeVal).inter
      (isClosed_le continuous_subtypeVal continuous_const)
  have hJo (i : ℕ) : OrdConnected (J i) := ⟨fun s hs t ht r hr ↦
    ⟨hs.1.trans (Subtype.coe_le_coe.2 hr.1), (Subtype.coe_le_coe.2 hr.2).trans ht.2⟩⟩
  have habs (s t : unitInterval) : |(s : ℝ) - t| = dist s t := rfl
  have hxJ (i : ℕ) : ψ i x ∈ J i := by
    have h1 := abs_le.1 (habs (ψ i x) (φ x)).le
    have h2 := Subtype.coe_le_coe.2 hx.1
    have h3 := Subtype.coe_le_coe.2 hx.2
    exact ⟨by linarith [h1.1], by linarith [h1.2]⟩
  choose C hCs hxC hCc hCi using fun i ↦
    exists_lift_of_isOpenMap (hψ i) (hψo i) (hJc i) (hJo i).isPreconnected (hxJ i)
  obtain ⟨L, -, hLc, hLmem, hLsub⟩ := ContinuumTools.exists_limit U C
    (Eventually.of_forall fun i ↦ (hCc i).isPreconnected) (Eventually.of_forall hxC)
    (tendsto_const_nhds (x := x))
  have hLQ : L ⊆ φ ⁻¹' Icc c d := by
    have hε (ε : ℝ) (hε : 0 < ε) : L ⊆ {z | (c : ℝ) - ε ≤ φ z ∧ (φ z : ℝ) ≤ d + ε} := by
      refine hLsub _ ((isClosed_le continuous_const (continuous_subtypeVal.comp hφ)).inter
        (isClosed_le (continuous_subtypeVal.comp hφ) continuous_const)) (hU ?_)
      obtain ⟨N, hN⟩ := hlim (ε / 2) (half_pos hε)
      filter_upwards [eventually_ge_atTop N] with i hi z hz
      have h1 := abs_lt.1 ((habs (ψ i z) (φ z)).trans_lt (hN i hi z))
      have h2 : δ i < ε / 2 := hN i hi x
      have h3 : ψ i z ∈ J i := hCs i hz
      exact ⟨by linarith [h3.1, h1.2], by linarith [h3.2, h1.1]⟩
    intro z hz
    refine ⟨Subtype.coe_le_coe.1 (le_of_forall_pos_le_add fun ε h ↦ ?_),
      Subtype.coe_le_coe.1 (le_of_forall_pos_le_add fun ε h ↦ (hε ε h hz).2)⟩
    linarith [(hε ε h hz).1]
  refine ⟨L, hLQ, hLmem _ x (Eventually.of_forall hxC) tendsto_const_nhds, hLc,
    subset_antisymm (image_subset_iff.2 hLQ) fun t ht ↦ ?_⟩
  have htJ (i : ℕ) : t ∈ J i := by
    have h1 : 0 ≤ δ i := dist_nonneg
    exact ⟨by linarith [Subtype.coe_le_coe.2 ht.1], by linarith [Subtype.coe_le_coe.2 ht.2]⟩
  have hb (i : ℕ) : ∃ b ∈ C i, ψ i b = t := by
    have : t ∈ ψ i '' C i := by rw [hCi i]; exact htJ i
    exact this
  choose b hbC hbt using hb
  obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (U.map b) (by simp)
  have hz : Tendsto b U (𝓝 z) := hz
  refine ⟨z, hLmem b z (Eventually.of_forall hbC) hz, ?_⟩
  refine tendsto_nhds_unique ((hφ.tendsto z).comp hz) ?_
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨N, hN⟩ := hlim ε hε
  refine hU ?_
  filter_upwards [eventually_ge_atTop N] with i hi
  have := hN i hi (b i)
  rwa [hbt, dist_comm] at this

/-- A map into an inverse limit whose coordinate maps lift subintervals lifts subcontinua. -/
public theorem isConfluentMap_of_proj {b : ℕ → unitInterval → unitInterval} {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] {f : X → Lim b} (hf : Continuous f)
    (hfs : Surjective f)
    (h : ∀ (j : ℕ) (Q : Set unitInterval), IsCompact Q → IsConnected Q → ∀ x, (f x).val j ∈ Q →
      ∃ C ⊆ {x | (f x).val j ∈ Q}, x ∈ C ∧ IsConnected C ∧ (fun x ↦ (f x).val j) '' C = Q) :
    IsConfluentMap f := by
  refine ⟨hf, hfs, fun K hK hKc _ x hx ↦ ?_⟩
  let q (j : ℕ) (y : Lim b) : unitInterval := y.val j
  have hq (j : ℕ) : Continuous (q j) := (continuous_apply j).comp continuous_subtypeVal
  choose C hCs hxC hCc hCi using fun j ↦ h j (q j '' K) (hK.image (hq j))
    (hKc.image _ (hq j).continuousOn) x ⟨f x, hx, rfl⟩
  let U : Ultrafilter ℕ := hyperfilter ℕ
  have hU : (U : Filter ℕ) ≤ atTop := Nat.hyperfilter_le_atTop
  obtain ⟨L, -, hLc, hLmem, hLsub⟩ := ContinuumTools.exists_limit U C
    (Eventually.of_forall fun i ↦ (hCc i).isPreconnected) (Eventually.of_forall hxC)
    (tendsto_const_nhds (x := x))
  have hL (j : ℕ) : L ⊆ {z | (f z).val j ∈ q j '' K} := by
    refine hLsub _ ((hK.image (hq j)).isClosed.preimage ((hq j).comp hf)) (hU ?_)
    filter_upwards [eventually_ge_atTop j] with i hi z hz
    obtain ⟨k, hk, hkz⟩ : (f z).val i ∈ q i '' K := hCs i hz
    exact ⟨k, hk, agree hi hkz⟩
  have hLK : L ⊆ f ⁻¹' K := by
    intro z hz
    choose k hk hkz using fun j ↦ hL j hz
    exact hK.isClosed.mem_of_tendsto (tendsto_of_agree hkz) (Eventually.of_forall hk)
  refine ⟨L, hLK, hLmem _ x (Eventually.of_forall hxC) tendsto_const_nhds, hLc,
    subset_antisymm (image_subset_iff.2 hLK) fun k hk ↦ ?_⟩
  have hb (i : ℕ) : ∃ z ∈ C i, (f z).val i = k.val i := by
    have : k.val i ∈ (fun x ↦ (f x).val i) '' C i := by rw [hCi i]; exact ⟨k, hk, rfl⟩
    exact this
  choose z hzC hzk using hb
  obtain ⟨w, -, hw⟩ := isCompact_univ.ultrafilter_le_nhds (U.map z) (by simp)
  have hw : Tendsto z U (𝓝 w) := hw
  exact ⟨w, hLmem z w (Eventually.of_forall hzC) hw, tendsto_nhds_unique
    ((hf.tendsto w).comp hw) ((tendsto_of_agree (b := fun i ↦ f (z i)) hzk).mono_left hU)⟩

end TopologyByExample.OpenProblems.Resolved.IntervalLimits
