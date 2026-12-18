/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ErdosNormSplit
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.MillerStageCurves
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin025
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.SeqDiscreteTransfers
public import TopologyByExample.Theorems.UltrafilterHalfCorkscrew

/-!
# Sequentially discrete ultrafilter bridges and bridge trees

Countably many copies of `ErdosNormSplit.Space` approach a single point along a free ultrafilter.
Every clopen neighbourhood of the lower port contains ultrafilter-many marked upper ports, even
though the bridge is sequentially discrete, Lindelöf, separable, normal, and totally disconnected.

Attaching a fresh bridge copy at every vertex of a tree while identifying the upper ports with a
shared countable set of global apexes yields `SeqBridgeTree B`, which preserves normality,
sequential discreteness, and biconnectedness with a countable dispersion set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.SeqBridge

/-- The base totally disconnected, non-totally-separated sequentially discrete space. -/
abbrev Z := ErdosNormSplit.Space

/-- The base parameter in the inseparable quasicomponent. -/
def p : Z := ErdosNormSplit.Space.exists_shared_pair.choose

/-- The upper parameter in the same quasicomponent as `p`. -/
def q : Z := ErdosNormSplit.Space.exists_shared_pair.choose_spec.choose

/-- The two marked parameters are distinct. -/
theorem p_ne_q : p ≠ q := ErdosNormSplit.Space.exists_shared_pair.choose_spec.choose_spec.1

/-- Every clopen subset of `Z` containing `p` also contains `q`. -/
theorem mem_of_isClopen {A : Set Z} (hA : IsClopen A) (hp : p ∈ A) : q ∈ A :=
  ErdosNormSplit.Space.exists_shared_pair.choose_spec.choose_spec.2 hA hp

/-- The sequentially discrete ultrafilter bridge. -/
abbrev Space := {x : Z × UltrafilterNat // x.2 = .infty → x.1 = p}

/-- The point over infinity (lower port). -/
def neg : Space := ⟨(p, .infty), fun _ ↦ rfl⟩

/-- Inclusion of the `n`-th copy of `Z`. -/
def slice (n : ℕ) (z : Z) : Space :=
  ⟨(z, .ofNat n), fun h ↦ (UltrafilterNat.ofNat_ne_infty n h).elim⟩

/-- The marked upper port of the `n`-th row. -/
def topPt (n : ℕ) : Space := slice n q

theorem topPt_injective : Function.Injective topPt := fun _ _ h ↦
  UltrafilterNat.ofNat_injective (congrArg (fun x : Space ↦ x.val.2) h)

theorem topPt_ne_neg (n : ℕ) : topPt n ≠ neg := fun h ↦
  UltrafilterNat.ofNat_ne_infty n (congrArg (fun x : Space ↦ x.val.2) h)

/-- Embedding of `UltrafilterNat` along the `p`-spine. -/
def spine (t : UltrafilterNat) : Space := ⟨(p, t), fun _ ↦ rfl⟩

theorem continuous_spine : Continuous spine :=
  (continuous_const.prodMk continuous_id).subtype_mk _

theorem continuous_slice (n : ℕ) : Continuous (slice n) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The `n`-th finite row. -/
def row (n : ℕ) : Set Space := (fun x : Space ↦ x.val.2) ⁻¹' {UltrafilterNat.ofNat n}

theorem isClopen_row (n : ℕ) : IsClopen (row n) :=
  (UltrafilterNat.isClopen_singleton_ofNat n).preimage (continuous_snd.comp continuous_subtypeVal)

@[simp] theorem topPt_mem_row (i n : ℕ) : topPt i ∈ row n ↔ i = n :=
  UltrafilterNat.ofNat_injective.eq_iff

@[simp] theorem neg_notMem_row (n : ℕ) : neg ∉ row n :=
  fun h ↦ UltrafilterNat.ofNat_ne_infty n h.symm

theorem eq_neg_or_slice (x : Space) : x = neg ∨ ∃ n z, x = slice n z := by
  obtain ⟨⟨z, t⟩, h⟩ := x
  cases t with
  | infty => exact Or.inl (Subtype.ext (Prod.ext (h rfl) rfl))
  | ofNat n => exact Or.inr ⟨n, z, rfl⟩

theorem range_topPt : range topPt = (fun x : Space ↦ x.val.1) ⁻¹' {q} := by
  ext x
  rcases eq_neg_or_slice x with rfl | ⟨n, z, rfl⟩
  · exact iff_of_false (fun ⟨i, hi⟩ ↦ topPt_ne_neg i hi) p_ne_q
  · constructor
    · rintro ⟨i, hi⟩; exact (congrArg (fun x : Space ↦ x.val.1) hi).symm
    · intro hz; exact ⟨n, congrArg (slice n) (show z = q from hz).symm⟩

theorem isClosed_topPts (D : Set ℕ) : IsClosed (topPt '' D) := by
  have hclosed : IsClosed (range topPt) := by
    rw [range_topPt]
    exact isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have he : topPt '' D = range topPt \ ⋃ n ∈ Dᶜ, row n := by
    ext x
    constructor
    · rintro ⟨i, hi, rfl⟩; exact ⟨mem_range_self i, by simpa using hi⟩
    · rintro ⟨⟨i, rfl⟩, h⟩; exact ⟨i, by simpa using h, rfl⟩
  rw [he]
  exact hclosed.sdiff (isOpen_biUnion fun n _ ↦ (isClopen_row n).isOpen)

theorem isClosed_of_subset_ports {s : Set Space} (hs : s ⊆ insert neg (range topPt)) :
    IsClosed s := by
  classical
  have he : s = (s ∩ {neg}) ∪ topPt '' (topPt ⁻¹' s) := by
    rw [image_preimage_eq_inter_range]
    ext x; specialize @hs x
    simp only [mem_insert_iff, mem_union, mem_inter_iff, mem_singleton_iff] at *
    tauto
  rw [he]
  exact ((finite_singleton neg).subset inter_subset_right).isClosed.union (isClosed_topPts _)

/-- Keep the lower port and all rows indexed by `D`. -/
def keep (D : Set ℕ) : Set Space := (fun x : Space ↦ x.val.2) ⁻¹' UltrafilterNat.opt D

@[simp] theorem neg_mem_keep (D : Set ℕ) : neg ∈ keep D := trivial

@[simp] theorem slice_mem_keep (D : Set ℕ) (n : ℕ) (z : Z) : slice n z ∈ keep D ↔ n ∈ D := Iff.rfl

theorem isClopen_keep {D : Set ℕ} (hD : D ∈ freeU) : IsClopen (keep D) :=
  (UltrafilterNat.isClopen_opt hD).preimage (continuous_snd.comp continuous_subtypeVal)

/-- On any ultrafilter-large family of rows, a clopen neighbourhood of `neg` contains
ultrafilter-many marked upper ports. -/
theorem mem_freeU_of_isClopen {D : Set ℕ} (hD : D ∈ freeU) {V : Set (keep D)}
    (hV : IsClopen V) (hneg : ⟨neg, neg_mem_keep D⟩ ∈ V) :
    {n | ∃ h : n ∈ D, (⟨topPt n, h⟩ : keep D) ∈ V} ∈ freeU := by
  have hopen : IsOpen ((↑) '' V : Set Space) :=
    (isClopen_keep hD).isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ hV.isOpen
  have hbase : neg ∈ ((↑) '' V : Set Space) := ⟨_, hneg, rfl⟩
  have htrace := UltrafilterNat.isOpen_iff.mp (hopen.preimage continuous_spine) hbase
  refine mem_of_superset htrace ?_
  rintro n ⟨x, hx, he⟩
  have hn : n ∈ D := show spine (.ofNat n) ∈ keep D from he ▸ x.property
  let f (z : Z) : keep D := ⟨slice n z, hn⟩
  have hf : Continuous f := (continuous_slice n).subtype_mk _
  have hp : f p ∈ V := by
    have h : f p = x := Subtype.ext he.symm
    rwa [h]
  exact ⟨hn, mem_of_isClopen (hV.preimage hf) hp⟩

/-- The lower piece after removing the marked upper ports on `D`. -/
def lower (D : Set ℕ) : Set Space := keep D \ topPt '' D

theorem isOpen_lower {D : Set ℕ} (hD : D ∈ freeU) : IsOpen (lower D) :=
  (isClopen_keep hD).isOpen.sdiff (isClosed_topPts D)

@[simp] theorem neg_mem_lower (D : Set ℕ) : neg ∈ lower D :=
  ⟨trivial, fun ⟨i, _, hi⟩ ↦ topPt_ne_neg i hi⟩

@[simp] theorem topPt_notMem_lower (D : Set ℕ) (n : ℕ) : topPt n ∉ lower D :=
  fun hn ↦ hn.2 ⟨n, hn.1, rfl⟩

theorem lower_union_rows (D : Set ℕ) : lower D ∪ (⋃ n ∈ Dᶜ, row n) = (topPt '' D)ᶜ := by
  have h : (⋃ n ∈ Dᶜ, row n) = (keep D)ᶜ := by
    ext x
    rcases eq_neg_or_slice x with rfl | ⟨n, z, rfl⟩
    · simp
    · simp [row, slice, keep, UltrafilterNat.ofNat_injective.eq_iff]
  rw [h]
  ext x
  have hx : x ∈ topPt '' D → x ∈ keep D := by rintro ⟨n, hn, rfl⟩; exact hn
  change (x ∈ keep D ∧ x ∉ topPt '' D ∨ x ∉ keep D) ↔ x ∉ topPt '' D
  tauto

theorem range_slice (n : ℕ) : range (slice n) = row n := by
  ext x
  constructor
  · rintro ⟨z, rfl⟩; exact rfl
  · intro hx; exact ⟨x.val.1, Subtype.ext (Prod.ext rfl (show x.val.2 = .ofNat n from hx).symm)⟩

theorem isClosedEmbedding_slice (n : ℕ) : IsClosedEmbedding (slice n) :=
  ⟨IsEmbedding.of_leftInverse (fun _ ↦ rfl) (continuous_fst.comp continuous_subtypeVal)
      (continuous_slice n),
    range_slice n ▸ (isClopen_row n).isClosed⟩

theorem isOpenEmbedding_slice (n : ℕ) : IsOpenEmbedding (slice n) :=
  ⟨(isClosedEmbedding_slice n).isEmbedding, range_slice n ▸ (isClopen_row n).isOpen⟩

instance : Nonempty Space := ⟨neg⟩

instance : TotallyDisconnectedSpace Space := by
  let : TotallySeparatedSpace UltrafilterNat :=
    totallySeparatedSpace_iff_exists_isClopen.mpr fun x y h ↦ by
      obtain ⟨s, hs, hx, hsub⟩ := UltrafilterNat.exists_isClopen_subset isOpen_compl_singleton
        (mem_compl_singleton_iff.mpr h)
      exact ⟨s, hs, hx, fun hy ↦ hsub hy rfl⟩
  infer_instance

instance : LindelofSpace Space := by
  refine isLindelof_univ_iff.mp ?_
  have he : (univ : Set Space) = {neg} ∪ ⋃ n, range (slice n) := by
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    rcases eq_neg_or_slice x with rfl | ⟨n, z, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_iUnion.mpr ⟨n, mem_range_self z⟩)
  rw [he]
  exact isLindelof_singleton.union (isLindelof_iUnion fun n ↦ isLindelof_range (continuous_slice n))

instance : SeparableSpace Space := by
  apply isSeparable_univ_iff.mp
  have he : (univ : Set Space) = {neg} ∪ ⋃ n, range (slice n) := by
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    rcases eq_neg_or_slice x with rfl | ⟨n, z, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_iUnion.mpr ⟨n, mem_range_self z⟩)
  rw [he]
  exact (countable_singleton _).isSeparable.union
    (IsSeparable.iUnion fun n ↦ isSeparable_range (continuous_slice n))

instance : NormalSpace Space := by
  have : ParacompactSpace Space := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem sequentiallyDiscreteSpace_ultrafilterNat :
    SequentiallyDiscreteSpace UltrafilterNat := by
  classical
  refine ⟨fun u x hconv ↦ ?_⟩
  cases x with
  | ofNat n =>
    exact hconv ((UltrafilterNat.isClopen_singleton_ofNat n).isOpen.mem_nhds rfl)
  | infty =>
    by_contra hnot
    have hfreq : ∃ᶠ n in atTop, u n ≠ .infty := Filter.not_eventually.mp hnot
    obtain ⟨φ, hφ_strict, hφ_ne⟩ := extraction_of_frequently_atTop hfreq
    have hval : ∀ k, ∃ m, u (φ k) = .ofNat m := fun k ↦ by
      cases h : u (φ k) with
      | infty => exact (hφ_ne k h).elim
      | ofNat m => exact ⟨m, rfl⟩
    choose m hm using hval
    have hfin : ∀ a : ℕ, {k | m k = a}.Finite := fun a ↦ by
      have hopen : IsOpen ({UltrafilterNat.ofNat a}ᶜ) :=
        (UltrafilterNat.isClopen_singleton_ofNat a).isClosed.isOpen_compl
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        ((hconv.comp hφ_strict.tendsto_atTop)
          (hopen.mem_nhds (UltrafilterNat.ofNat_ne_infty a).symm))
      exact (Set.finite_lt_nat N).subset fun k hk ↦ by
        by_contra hge
        exact hN k (not_lt.mp hge) (by change u (φ k) = UltrafilterNat.ofNat a; rw [hm k, hk])
    have hstep : ∀ N : ℕ, ∃ k ≥ N, ∀ j < N, m k ≠ m j := fun N ↦ by
      have hS : (⋃ j < N, {k | m k = m j}).Finite := (Set.finite_lt_nat N).biUnion fun j _ ↦ hfin _
      obtain ⟨k, hk⟩ := (Set.infinite_univ.sdiff (hS.union (Set.finite_lt_nat N))).nonempty
      exact ⟨k, not_lt.mp fun h ↦ hk.2 (Or.inr h), fun j hj heq ↦
        hk.2 (Or.inl (mem_iUnion₂.mpr ⟨j, hj, heq⟩))⟩
    let ψ : ℕ → ℕ := Nat.rec (hstep 0).choose fun n prev ↦ (hstep (prev + 1)).choose
    have hψ_strict : StrictMono ψ :=
      strictMono_nat_of_lt_succ fun n ↦ (hstep (ψ n + 1)).choose_spec.1
    have hψ_inj : Function.Injective (fun n ↦ m (ψ n)) := by
      intro n₁ n₂ heq
      wlog hlt : n₁ < n₂ generalizing n₁ n₂
      · rcases eq_or_lt_of_le (not_lt.mp hlt) with rfl | hgt
        · rfl
        · exact (this heq.symm hgt).symm
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      exact ((hstep (ψ (n₁ + d) + 1)).choose_spec.2 (ψ n₁)
        (Nat.lt_succ_of_le (hψ_strict.monotone (Nat.le_add_right n₁ d))) heq.symm).elim
    let E : Set ℕ := range (fun n ↦ m (ψ (2 * n)))
    let O : Set ℕ := range (fun n ↦ m (ψ (2 * n + 1)))
    have hdisj : Disjoint E O := by
      rw [Set.disjoint_left]
      rintro _ ⟨a, rfl⟩ ⟨b, heq⟩
      have := @hψ_inj (2 * b + 1) (2 * a) heq
      omega
    have hpick : ∃ (A : Set ℕ) (g : ℕ → ℕ), Aᶜ ∈ freeU ∧ StrictMono g ∧ ∀ n, m (g n) ∈ A := by
      by_cases hE : E ∈ freeU
      · exact ⟨O, fun n ↦ ψ (2 * n + 1), mem_of_superset hE hdisj.subset_compl_right,
          hψ_strict.comp (show StrictMono (fun n ↦ 2 * n + 1) from fun a b h ↦ by
            dsimp only; omega),
          fun n ↦ ⟨n, rfl⟩⟩
      · exact ⟨E, fun n ↦ ψ (2 * n), (Ultrafilter.mem_or_compl_mem freeU E).resolve_left hE,
          hψ_strict.comp (show StrictMono (fun n ↦ 2 * n) from fun a b h ↦ by
            dsimp only; omega),
          fun n ↦ ⟨n, rfl⟩⟩
    obtain ⟨A, g, hAc, hg_strict, hgA⟩ := hpick
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      (((hconv.comp hφ_strict.tendsto_atTop).comp hg_strict.tendsto_atTop)
        ((UltrafilterNat.isClopen_opt hAc).isOpen.mem_nhds trivial))
    have hmem := hN N le_rfl
    change u (φ (g N)) ∈ UltrafilterNat.opt Aᶜ at hmem
    rw [hm (g N)] at hmem
    exact hmem (hgA N)

instance : SequentiallyDiscreteSpace Space := by
  have : Nonempty UltrafilterNat := ⟨.infty⟩
  have : SequentiallyDiscreteSpace UltrafilterNat := sequentiallyDiscreteSpace_ultrafilterNat
  have : SequentiallyDiscreteSpace (Z × UltrafilterNat) :=
    prod_sequentiallyDiscreteSpace_iff.mpr ⟨inferInstance, inferInstance⟩
  exact sequentiallyDiscreteSpace_of_isEmbedding IsEmbedding.subtypeVal

theorem card_le : #Space ≤ 2 ^ 𝔠 := by
  have h1 : #Space ≤ #(Z × UltrafilterNat) := mk_subtype_le _
  have h2 : #(Z × UltrafilterNat) ≤ 2 ^ 𝔠 := by
    rw [mk_prod, lift_uzero, lift_uzero]
    have hU : #UltrafilterNat ≤ ℵ₀ := by
      have : Countable UltrafilterNat := by
        refine Function.Surjective.countable (f := fun o : Option ℕ ↦
          Option.elim o UltrafilterNat.infty UltrafilterNat.ofNat) fun t ↦ ?_
        cases t with
        | infty => exact ⟨none, rfl⟩
        | ofNat n => exact ⟨some n, rfl⟩
      exact mk_le_aleph0_iff.mpr this
    have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
      aleph0_le_continuum.trans (cantor 𝔠).le
    exact (mul_le_mul' ErdosNormSplit.Space.card_le (hU.trans hinf)).trans_eq (mul_eq_self hinf)
  exact h1.trans h2

/-- Ordinary points of the sequentially discrete bridge. -/
abbrev Ord := {x : Space // x ≠ neg ∧ ∀ n, x ≠ topPt n}

end TopologyByExample.SeqBridge

/-! ### The sequentially discrete ultrafilter bridge tree -/

namespace TopologyByExample

open SeqBridge

/-- The ultrafilter bridge tree built from `SeqBridge.Space` over a base space `B`. -/
inductive SeqBridgeTree (B : Type) : Type where
  | apex (n : ℕ)
  | base (b : B)
  | child (parent : SeqBridgeTree B) (p : SeqBridge.Ord)

namespace SeqBridgeTree

variable {B : Type}

/-- Tree depth of a node. -/
def depth : SeqBridgeTree B → ℕ
  | .apex _ => 0
  | .base _ => 0
  | .child w _ => w.depth + 1

theorem apex_injective : Function.Injective (apex (B := B)) := fun _ _ h ↦ by cases h; rfl
theorem base_injective : Function.Injective (base (B := B)) := fun _ _ h ↦ by cases h; rfl

/-- The bridge attachment map at vertex `w`. -/
def copy (w : SeqBridgeTree B) (x : SeqBridge.Space) : SeqBridgeTree B := by
  classical
  exact if hneg : x = neg then w
    else if htop : ∃ n, x = topPt n then .apex htop.choose
    else .child w ⟨x, hneg, fun n hn ↦ htop ⟨n, hn⟩⟩

@[simp] theorem copy_neg (w : SeqBridgeTree B) : copy w neg = w := by
  unfold copy; exact dite_eq_left rfl

@[simp] theorem copy_topPt (w : SeqBridgeTree B) (n : ℕ) : copy w (topPt n) = .apex n := by
  classical
  unfold copy
  rw [dite_eq_right (topPt_ne_neg n)]
  have hex : ∃ m, topPt n = topPt m := ⟨n, rfl⟩
  rw [dite_eq_left hex]
  exact congrArg apex (topPt_injective hex.choose_spec).symm

@[simp] theorem copy_ord (w : SeqBridgeTree B) (p : SeqBridge.Ord) : copy w p.val = .child w p := by
  classical
  unfold copy
  rw [dite_eq_right p.property.1]
  have hnot : ¬∃ n, p.val = topPt n := fun ⟨n, hn⟩ ↦ p.property.2 n hn
  rw [dite_eq_right hnot]

theorem bridge_cases (x : SeqBridge.Space) :
    x = neg ∨ (∃ n, x = topPt n) ∨ ∃ p : SeqBridge.Ord, x = p.val := by
  by_cases hneg : x = neg
  · exact Or.inl hneg
  · by_cases htop : ∃ n, x = topPt n
    · exact Or.inr (Or.inl htop)
    · exact Or.inr (Or.inr ⟨⟨x, hneg, fun n hn ↦ htop ⟨n, hn⟩⟩, rfl⟩)

theorem mem_copy_preimage {w : SeqBridgeTree B} {s : Set (SeqBridgeTree B)} {x : SeqBridge.Space} :
    x ∈ copy w ⁻¹' s ↔
      (x = neg ∧ w ∈ s) ∨
      (∃ n, x = topPt n ∧ .apex n ∈ s) ∨
      (∃ p : SeqBridge.Ord, x = p.val ∧ .child w p ∈ s) := by
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · constructor
    · intro h; rw [mem_preimage, copy_neg] at h; exact Or.inl ⟨rfl, h⟩
    · rintro (⟨_, hmem⟩ | ⟨n, hn, _⟩ | ⟨p, hp, _⟩)
      · rwa [mem_preimage, copy_neg]
      · exact (topPt_ne_neg n hn.symm).elim
      · exact (p.property.1 hp.symm).elim
  · constructor
    · intro h; rw [mem_preimage, copy_topPt] at h; exact Or.inr (Or.inl ⟨n, rfl, h⟩)
    · rintro (⟨h, _⟩ | ⟨m, hm, hmem⟩ | ⟨p, hp, _⟩)
      · exact (topPt_ne_neg n h).elim
      · rw [mem_preimage, copy_topPt, topPt_injective hm]; exact hmem
      · exact (p.property.2 n hp.symm).elim
  · constructor
    · intro h; rw [mem_preimage, copy_ord] at h; exact Or.inr (Or.inr ⟨p, rfl, h⟩)
    · rintro (⟨h, _⟩ | ⟨n, hn, _⟩ | ⟨q, hq, hmem⟩)
      · exact (p.property.1 h).elim
      · exact (p.property.2 n hn).elim
      · have : p = q := Subtype.ext hq
        subst this
        rwa [mem_preimage, copy_ord]

instance : Nonempty (SeqBridgeTree B) := ⟨.apex 0⟩
instance : Nontrivial (SeqBridgeTree B) := ⟨⟨.apex 0, .apex 1, fun h ↦ by cases h⟩⟩

/-- The finite ancestor chain of a node. -/
def ancestors : SeqBridgeTree B → Set (SeqBridgeTree B)
  | .apex n => {.apex n}
  | .base b => {.base b}
  | .child w q => insert (.child w q) (ancestors w)

theorem self_mem_ancestors (p : SeqBridgeTree B) : p ∈ ancestors p := by
  cases p <;> simp [ancestors]

theorem finite_ancestors (p : SeqBridgeTree B) : (ancestors p).Finite := by
  induction p with
  | apex _ | base _ => exact Set.finite_singleton _
  | child _ _ ih => exact ih.insert _

theorem parent_mem_ancestors_of_child {p w : SeqBridgeTree B} {q : SeqBridge.Ord}
    (h : .child w q ∈ ancestors p) : w ∈ ancestors p := by
  induction p with
  | apex _ | base _ => cases h
  | child u _ ih =>
    rcases h with heq | hmem
    · cases heq; exact Or.inr (self_mem_ancestors w)
    · exact Or.inr (ih hmem)

/-! ### Final topology -/

variable [TopologicalSpace B]

instance : TopologicalSpace (SeqBridgeTree B) where
  IsOpen s := IsOpen (base ⁻¹' s) ∧ ∀ w : SeqBridgeTree B, IsOpen (copy w ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h₁ h₂ := ⟨h₁.1.inter h₂.1, fun w ↦ (h₁.2 w).inter (h₂.2 w)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun w ↦ ?_⟩
    · rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).2 w

theorem isOpen_iff {s : Set (SeqBridgeTree B)} :
    IsOpen s ↔ IsOpen (base ⁻¹' s) ∧ ∀ w, IsOpen (copy w ⁻¹' s) := Iff.rfl

theorem isClosed_iff {s : Set (SeqBridgeTree B)} :
    IsClosed s ↔ IsClosed (base ⁻¹' s) ∧ ∀ w, IsClosed (copy w ⁻¹' s) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp only [preimage_compl, isOpen_compl_iff]

theorem continuous_base : Continuous (base (B := B)) := continuous_def.mpr fun _ h ↦ h.1
theorem continuous_copy (w : SeqBridgeTree B) : Continuous (copy w) :=
  continuous_def.mpr fun _ h ↦ h.2 w

theorem isClosedEmbedding_base : IsClosedEmbedding (base (B := B)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base base_injective ?_
  intro F hF
  rw [isClosed_iff]
  refine ⟨by rwa [preimage_image_eq _ base_injective], fun w ↦ ?_⟩
  by_cases hw : w ∈ base '' F
  · have heq : copy w ⁻¹' (base '' F) = {SeqBridge.neg} := by
      ext x; rw [mem_copy_preimage, mem_singleton_iff]
      constructor
      · rintro (⟨rfl, _⟩ | ⟨_, _, ⟨_, _, hb⟩⟩ | ⟨_, _, ⟨_, _, hb⟩⟩)
        · rfl
        · cases hb
        · cases hb
      · rintro rfl; exact Or.inl ⟨rfl, hw⟩
    rw [heq]; exact isClosed_singleton
  · have heq : copy w ⁻¹' (base '' F) = ∅ := by
      ext x; rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
      rintro (⟨_, hmem⟩ | ⟨_, _, ⟨_, _, hb⟩⟩ | ⟨_, _, ⟨_, _, hb⟩⟩)
      · exact hw hmem
      · cases hb
      · cases hb
    rw [heq]; exact isClosed_empty

omit [TopologicalSpace B] in
theorem isClosed_copy_preimage_singleton (w x : SeqBridgeTree B) : IsClosed (copy w ⁻¹' {x}) := by
  cases x with
  | apex n =>
    refine (((Set.finite_singleton SeqBridge.neg).union
      (Set.finite_singleton (topPt n))).subset fun y hy ↦ ?_).isClosed
    rw [mem_copy_preimage] at hy
    rcases hy with ⟨rfl, _⟩ | ⟨m, rfl, hm⟩ | ⟨_, _, hp⟩
    · exact Or.inl rfl
    · exact Or.inr (congrArg topPt (apex_injective hm))
    · cases hp
  | base b =>
    refine ((Set.finite_singleton SeqBridge.neg).subset fun y hy ↦ ?_).isClosed
    rw [mem_copy_preimage] at hy
    rcases hy with ⟨rfl, _⟩ | ⟨_, _, hm⟩ | ⟨_, _, hp⟩
    · rfl
    · cases hm
    · cases hp
  | child w₀ p₀ =>
    refine (((Set.finite_singleton SeqBridge.neg).union
      (Set.finite_singleton p₀.val)).subset fun y hy ↦ ?_).isClosed
    rw [mem_copy_preimage] at hy
    rcases hy with ⟨rfl, _⟩ | ⟨_, _, hm⟩ | ⟨p, rfl, hp⟩
    · exact Or.inl rfl
    · cases hm
    · cases hp; exact Or.inr rfl

omit [TopologicalSpace B] in
theorem isClosed_copy_preimage_apex_image (w : SeqBridgeTree B) (B₀ : Set ℕ) :
    IsClosed (copy w ⁻¹' (apex '' B₀)) := by
  by_cases hw : w ∈ apex '' B₀
  · have heq : copy w ⁻¹' (apex '' B₀) = {SeqBridge.neg} ∪ (topPt '' B₀) := by
      ext y; rw [mem_copy_preimage, mem_union, mem_singleton_iff]
      constructor
      · rintro (⟨rfl, _⟩ | ⟨n, rfl, ⟨m, hmB, hmn⟩⟩ | ⟨_, _, ⟨_, _, hm⟩⟩)
        · exact Or.inl rfl
        · exact Or.inr ⟨m, hmB, congrArg topPt (apex_injective hmn)⟩
        · cases hm
      · rintro (rfl | ⟨n, hnB, rfl⟩)
        · exact Or.inl ⟨rfl, hw⟩
        · exact Or.inr (Or.inl ⟨n, rfl, ⟨n, hnB, rfl⟩⟩)
    rw [heq]; exact isClosed_singleton.union (isClosed_topPts B₀)
  · have heq : copy w ⁻¹' (apex '' B₀) = (topPt '' B₀) := by
      ext y; rw [mem_copy_preimage]
      constructor
      · rintro (⟨_, hmem⟩ | ⟨n, rfl, ⟨m, hmB, hmn⟩⟩ | ⟨_, _, ⟨_, _, hm⟩⟩)
        · exact (hw hmem).elim
        · exact ⟨m, hmB, congrArg topPt (apex_injective hmn)⟩
        · cases hm
      · rintro ⟨n, hnB, rfl⟩; exact Or.inr (Or.inl ⟨n, rfl, ⟨n, hnB, rfl⟩⟩)
    rw [heq]; exact isClosed_topPts B₀

theorem isClosed_apex_image (D : Set ℕ) : IsClosed (apex (B := B) '' D) := by
  apply isClosed_iff.mpr
  refine ⟨?_, fun w ↦ isClosed_copy_preimage_apex_image w D⟩
  have he : base ⁻¹' (apex '' D) = (∅ : Set B) := by ext b; simp only [mem_preimage, mem_image,
      reduceCtorEq, and_false, exists_const, mem_empty_iff_false]
  rw [he]; exact isClosed_empty

theorem t1Space [T1Space B] : T1Space (SeqBridgeTree B) := by
  refine ⟨fun x ↦ ?_⟩
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ isClosed_copy_preimage_singleton w x⟩
  cases x with
  | base b =>
    have : base ⁻¹' {base b} = {b} := by ext c; simp only [mem_preimage, mem_singleton_iff,
        base_injective.eq_iff]
    rw [this]; exact isClosed_singleton
  | apex n =>
    have : (base (B := B)) ⁻¹' {apex n} = ∅ := by ext c; simp only [mem_preimage,
        mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
    rw [this]; exact isClosed_empty
  | child w₀ p₀ =>
    have : (base (B := B)) ⁻¹' {child w₀ p₀} = ∅ := by ext c; simp only [mem_preimage,
        mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
    rw [this]; exact isClosed_empty

omit [TopologicalSpace B] in
theorem injective_copy_base (b : B) : Function.Injective (copy (base b)) := by
  intro x y h
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩ <;>
    rcases bridge_cases y with rfl | ⟨m, rfl⟩ | ⟨q, rfl⟩ <;>
    simp only [copy_neg, copy_ord, copy_topPt, reduceCtorEq, apex.injEq, child.injEq,
      true_and] at h <;> first | rfl | cases h; rfl

theorem isClosedEmbedding_copy_base [T1Space B] (b : B) : IsClosedEmbedding (copy (base b)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (continuous_copy _)
    (injective_copy_base b) ?_
  intro K hK
  rw [isClosed_iff]
  constructor
  · refine ((finite_singleton b).subset ?_).isClosed
    rintro a ⟨x, _, h⟩
    rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨z, rfl⟩ <;> simpa using h.symm
  · intro w
    by_cases hw : w = base b
    · subst w; rwa [preimage_image_eq _ (injective_copy_base b)]
    · apply isClosed_of_subset_ports
      rintro x ⟨y, _, h⟩
      rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨z, rfl⟩
      · exact mem_insert _ _
      · exact mem_insert_of_mem _ (mem_range_self n)
      · rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨q, rfl⟩
        · simp only [copy_neg, ne_eq, copy_ord, reduceCtorEq] at h
        · simp only [copy_topPt, ne_eq, copy_ord, reduceCtorEq] at h
        · simp only [copy_ord, child.injEq] at h
          exact (hw h.1.symm).elim

/-! ### Normality via Tietze interpolation across bridges -/

private def endValues (a : ℕ → ℝ) (r : ℝ) (z : SeqBridge.Space) : ℝ := by
  classical
  exact if z = neg then r else a (Function.invFun topPt z)

@[simp] private theorem endValues_neg (a : ℕ → ℝ) (r : ℝ) : endValues a r neg = r := by
  simp only [endValues, ↓reduceIte]

@[simp] private theorem endValues_topPt (a : ℕ → ℝ) (r : ℝ) (n : ℕ) :
    endValues a r (topPt n) = a n := by
  simp only [endValues, topPt_ne_neg, ↓reduceIte, Function.leftInverse_invFun topPt_injective n]

private def Good (F₀ F₁ : Set (SeqBridgeTree B)) (x : SeqBridgeTree B) (v : ℝ) : Prop :=
  (x ∈ F₀ → v = 0) ∧ (x ∈ F₁ → v = 1)

private theorem extendBridge (F₀ F₁ : Set (SeqBridgeTree B)) (h₀ : IsClosed F₀) (h₁ : IsClosed F₁)
    (hd : Disjoint F₀ F₁) (a : ℕ → ℝ) (ha : ∀ n, Good F₀ F₁ (apex n) (a n))
    (w : SeqBridgeTree B) (r : ℝ) (hr : Good F₀ F₁ w r) :
    ∃ g : C(SeqBridge.Space, ℝ), g neg = r ∧ (∀ n, g (topPt n) = a n) ∧
      ∀ u, Good F₀ F₁ (copy w u) (g u) := by
  classical
  let P : Set SeqBridge.Space := insert neg (range topPt)
  have hP : ∀ s ⊆ P, IsClosed s := fun _ hs ↦ isClosed_of_subset_ports hs
  let K₀ := copy w ⁻¹' F₀
  let K₁ := copy w ⁻¹' F₁
  have hc₀ : IsClosed K₀ := h₀.preimage (continuous_copy w)
  have hc₁ : IsClosed K₁ := h₁.preimage (continuous_copy w)
  let b : SeqBridge.Space → ℝ := fun z ↦ if z ∈ K₁ then 1 else 0
  have hb₀ : EqOn b 0 K₀ := fun z hz ↦ ite_eq_right (disjoint_left.mp hd hz)
  have hb₁ : EqOn b 1 K₁ := fun _ hz ↦ ite_eq_left hz
  have hbc : ContinuousOn b (K₀ ∪ K₁) :=
    (continuousOn_const.congr hb₀).union_of_isClosed (continuousOn_const.congr hb₁) hc₀ hc₁
  have hbound (z : SeqBridge.Space) (hz : z ∈ P) : Good F₀ F₁ (copy w z) (endValues a r z) := by
    rcases hz with rfl | ⟨n, rfl⟩
    · simpa only [copy_neg, endValues_neg] using hr
    · simpa only [copy_topPt, endValues_topPt] using ha n
  obtain ⟨v, hvP, hvK⟩ := BiconnectedBridgeTree.exists_extension_on_ports P (K₀ ∪ K₁) hP
    (hc₀.union hc₁) (endValues a r) b hbc (by
      rintro z ⟨hp, hk⟩
      rcases hk with hz | hz
      · exact ((hbound z hp).1 hz).trans (hb₀ hz).symm
      · exact ((hbound z hp).2 hz).trans (hb₁ hz).symm)
  refine ⟨v, (hvP (Or.inl rfl)).trans (endValues_neg ..),
    fun n ↦ (hvP (Or.inr (mem_range_self n))).trans (endValues_topPt ..), fun u ↦ ?_⟩
  exact ⟨fun h ↦ (hvK (Or.inl h)).trans (hb₀ h), fun h ↦ (hvK (Or.inr h)).trans (hb₁ h)⟩

theorem normalSpace [NormalSpace B] : NormalSpace (SeqBridgeTree B) := by
  classical
  constructor
  intro F₀ F₁ h₀ h₁ hd
  obtain ⟨seed, hseed0, hseed1, _⟩ := exists_continuous_zero_one_of_isClosed
    (h₀.preimage continuous_base) (h₁.preimage continuous_base) (hd.preimage base)
  let a : ℕ → ℝ := fun n ↦ if apex n ∈ F₁ then 1 else 0
  have ha (n : ℕ) : Good F₀ F₁ (apex n) (a n) :=
    ⟨fun h ↦ ite_eq_right (disjoint_left.mp hd h), fun h ↦ ite_eq_left h⟩
  choose g hneg htop hgood using fun (w : SeqBridgeTree B) (r : {r : ℝ // Good F₀ F₁ w r}) ↦
    extendBridge F₀ F₁ h₀ h₁ hd a ha w r r.property
  let val (x : SeqBridgeTree B) : {r : ℝ // Good F₀ F₁ x r} := SeqBridgeTree.rec
    (motive := fun y ↦ {r : ℝ // Good F₀ F₁ y r}) (fun n ↦ ⟨a n, ha n⟩)
    (fun b ↦ ⟨seed b, fun h ↦ hseed0 h, fun h ↦ hseed1 h⟩)
    (fun w p t ↦ ⟨g w t p.val, by simpa using hgood w t p.val⟩) x
  let f : SeqBridgeTree B → ℝ := fun x ↦ (val x).val
  have hf_cont : Continuous f := by
    refine continuous_def.mpr fun U hU ↦ isOpen_iff.mpr ⟨?_, fun w ↦ ?_⟩
    · exact seed.continuous.isOpen_preimage _ hU
    · have heq : f ∘ copy w = g w (val w) := by
        ext z
        rcases bridge_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · change (val (copy w neg)).val = g w (val w) neg
          rw [copy_neg, hneg]
        · change (val (copy w (topPt n))).val = g w (val w) (topPt n)
          rw [copy_topPt, htop]
        · change (val (copy w p.val)).val = g w (val w) p.val
          rw [copy_ord]
      exact (show Continuous (f ∘ copy w) from heq ▸ (g w (val w)).continuous).isOpen_preimage _ hU
  refine ⟨f ⁻¹' Iio (1 / 2), f ⁻¹' Ioi (1 / 2), isOpen_Iio.preimage hf_cont,
    isOpen_Ioi.preimage hf_cont, fun x hx ↦ ?_, fun x hx ↦ ?_, disjoint_left.mpr fun x h1 h2 ↦ ?_⟩
  · change (val x).val < 1 / 2
    rw [(val x).property.1 hx]; norm_num
  · change 1 / 2 < (val x).val
    rw [(val x).property.2 hx]; norm_num
  · change f x < 1 / 2 at h1; change 1 / 2 < f x at h2; linarith

/-! ### Dispersion and biconnectedness -/

private def rowIndex (v : SeqBridge.Ord) : ℕ :=
  match v.val.val.2 with
  | .ofNat n => n
  | .infty => 0

private theorem eq_index_slice (v : SeqBridge.Ord) :
    v.val = slice (rowIndex v) v.val.val.1 := by
  rcases eq_neg_or_slice v.val with h | ⟨n, z, h⟩
  · exact (v.property.1 h).elim
  · have h2 : v.val.val.2 = .ofNat n := congrArg (fun x : SeqBridge.Space ↦ x.val.2) h
    have hi : rowIndex v = n := by simp only [rowIndex, ne_eq, h2]
    rw [hi]
    have h1 : v.val.val.1 = z := congrArg (fun x : SeqBridge.Space ↦ x.val.1) h
    rw [h1]; exact h

private theorem ordinary_mem_row (v : SeqBridge.Ord) (i : ℕ) : v.val ∈ row i ↔ rowIndex v = i := by
  nth_rw 1 [eq_index_slice v]
  exact UltrafilterNat.ofNat_injective.eq_iff

private theorem ordinary_mem_keep (v : SeqBridge.Ord) (D : Set ℕ) :
    v.val ∈ keep D ↔ rowIndex v ∈ D := by
  nth_rw 1 [eq_index_slice v]; rfl

private theorem ordinary_coord_ne (v : SeqBridge.Ord) : v.val.val.1 ≠ q := by
  intro he
  exact v.property.2 (rowIndex v) (by rw [topPt, ← he]; exact eq_index_slice v)

private def readNode {T : Type} (D : Set ℕ) (a : ℕ → T) (b : B → T)
    (g : SeqBridgeTree B → ℕ → Z → T) : SeqBridgeTree B → T := by
  classical
  exact fun x ↦ x.rec a b (fun w u t ↦ if rowIndex u ∈ D then t else g w (rowIndex u) u.val.val.1)

private theorem readNode_continuousOn {T : Type} [TopologicalSpace T] {D : Set ℕ}
    (hD : D ∈ freeU) (a : ℕ → T) (b : B → T) (hb : Continuous b)
    (g : SeqBridgeTree B → ℕ → Z → T) (hg : ∀ w n, Continuous (g w n))
    (hq : ∀ w n, g w n q = a n) :
    ContinuousOn (readNode D a b g) (apex '' D)ᶜ := by
  classical
  let f := readNode D a b g
  let S : Set (SeqBridgeTree B) := (apex '' D)ᶜ
  have hopen : IsOpen S := (isClosed_apex_image D).isOpen_compl
  apply (continuousOn_open_iff hopen).mpr
  intro V hV
  apply isOpen_iff.mpr
  refine ⟨hopen.1.inter (hV.preimage hb), fun w ↦ ?_⟩
  apply ContinuousOn.isOpen_inter_preimage _ (hopen.2 w) hV
  apply continuousOn_of_forall_continuousAt
  intro x hx
  have hx' : x ∈ (topPt '' D)ᶜ := by
    rintro ⟨n, hn, rfl⟩; exact hx ⟨n, hn, (copy_topPt w n).symm⟩
  rw [← lower_union_rows] at hx'
  rcases hx' with hl | hr
  · apply (continuousAt_const (y := f w)).congr_of_eventuallyEq
    filter_upwards [(isOpen_lower hD).mem_nhds hl] with z hz
    rcases bridge_cases z with rfl | ⟨i, rfl⟩ | ⟨u, rfl⟩
    · exact congrArg f (copy_neg w)
    · exact (topPt_notMem_lower D i hz).elim
    · change f (copy w u.val) = f w
      rw [copy_ord]
      simp only [f, readNode, ite_eq_left ((ordinary_mem_keep u D).mp hz.1)]
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hr
    have hpg : Continuous (fun z : SeqBridge.Space ↦ g w i z.val.1) :=
      (hg w i).comp (continuous_fst.comp continuous_subtypeVal)
    apply hpg.continuousAt.congr_of_eventuallyEq
    filter_upwards [(isClopen_row i).isOpen.mem_nhds hxi] with z hz
    rcases bridge_cases z with rfl | ⟨k, rfl⟩ | ⟨u, rfl⟩
    · exact (neg_notMem_row i hz).elim
    · obtain rfl := (topPt_mem_row k i).mp hz
      change f (copy w (topPt k)) = g w k q
      rw [copy_topPt]; exact (hq w k).symm
    · change f (copy w u.val) = g w i u.val.val.1
      rw [copy_ord]
      simp only [f, readNode, (ordinary_mem_row u i).mp hz, ite_eq_right hi]

private theorem child_contradiction {D : Set ℕ} (hD : D ∈ freeU)
    {C : Set (SeqBridgeTree B)} (hsub : C ⊆ (apex '' D)ᶜ) (hc : IsPreconnected C)
    {w₀ v : SeqBridgeTree B} {u₀ : SeqBridge.Ord}
    (hu : child w₀ u₀ ∈ C) (hv : v ∈ C) (hd : v.depth ≤ (child w₀ u₀).depth)
    (hne : child w₀ u₀ ≠ v) : False := by
  classical
  let i := rowIndex u₀
  let D' : Set ℕ := D \ {i}
  have hD' : D' ∈ freeU :=
    freeU.inter_mem hD (mem_freeU_of_cofinite (s := ({i} : Set ℕ)ᶜ) (by simp))
  let g (w : SeqBridgeTree B) (n : ℕ) (z : Z) := if w = w₀ ∧ n = i then z else q
  let f := readNode D' (fun _ ↦ q) (fun _ : B ↦ q) g
  have hcont : ContinuousOn f (apex '' D')ᶜ :=
    readNode_continuousOn hD' _ _ continuous_const g
      (fun w n ↦ by
        by_cases h : w = w₀ ∧ n = i
        · simp only [g, ite_eq_left h]; exact continuous_id
        · simpa only [g, ite_eq_right h] using (continuous_const : Continuous (fun _ : Z ↦ q)))
      (fun _ _ ↦ by simp [g])
  have step (w : SeqBridgeTree B) (r : SeqBridge.Ord) :
      f (child w r) = if rowIndex r ∈ D' then f w else g w (rowIndex r) r.val.val.1 := by
    by_cases h : rowIndex r ∈ D' <;> simp [f, readNode, h]
  have hsmall (u : SeqBridgeTree B) (hd' : u.depth ≤ w₀.depth) : f u = q := by
    induction u with
    | base _ | apex _ => rfl
    | child w r ih =>
      have hlt : w.depth < w₀.depth := hd'
      have hne' : w ≠ w₀ := fun h ↦ (Nat.lt_irrefl _) (h ▸ hlt)
      rw [step]; simp only [ih hlt.le, ne_eq, hne', false_and, ↓reduceIte, ite_self, g]
  have hval : f (child w₀ u₀) = u₀.val.val.1 := by simp only [readNode, Set.mem_sdiff,
      mem_singleton_iff, not_true_eq_false, and_false, ↓reduceIte, and_self, ne_eq, f, D', i, g]
  have hs : C ⊆ (apex '' D')ᶜ := hsub.trans (compl_subset_compl.mpr (image_mono sdiff_subset))
  have he : f v = u₀.val.val.1 :=
    ((hc.image f (hcont.mono hs)).subsingleton (mem_image_of_mem f hv)
      (mem_image_of_mem f hu)).trans hval
  cases v with
  | base _ | apex _ => exact ordinary_coord_ne u₀ he.symm
  | child w r =>
    have hle : w.depth ≤ w₀.depth := Nat.le_of_succ_le_succ hd
    rw [step, hsmall _ hle] at he
    by_cases h : rowIndex r ∈ D'
    · exact ordinary_coord_ne u₀ (by simpa only [ite_eq_left h] using he.symm)
    rw [ite_eq_right h] at he
    by_cases heq : w = w₀ ∧ rowIndex r = i
    · obtain ⟨rfl, hr⟩ := heq
      have hz : r.val.val.1 = u₀.val.val.1 := by simpa only [g, hr, and_self, ite_true] using he
      have hru : r = u₀ := Subtype.ext ((eq_index_slice r).trans
        (by rw [hr, hz]; exact (eq_index_slice u₀).symm))
      exact hne (congrArg (child w) hru.symm)
    · exact ordinary_coord_ne u₀ (by simpa only [g, ite_eq_right heq] using he.symm)

theorem isTotallyDisconnected_compl_apex [TotallyDisconnectedSpace B]
    {D : Set ℕ} (hD : D ∈ freeU) :
    IsTotallyDisconnected (apex '' D : Set (SeqBridgeTree B))ᶜ := by
  classical
  intro C hsub hc x hx y hy
  by_contra hne
  have nonbase {u v : SeqBridgeTree B} (hu : u ∈ C) (hv : v ∈ C)
      (hne' : u ≠ v) (hd : v.depth ≤ u.depth) (hn : ∀ b, u ≠ base b) : False := by
    cases u with
    | base b => exact hn b rfl
    | child w r => exact child_contradiction hD hsub hc hu hv hd hne'
    | apex m =>
      let a (n : ℕ) := decide (m = n)
      let f := readNode D a (fun _ : B ↦ false) (fun _ n _ ↦ a n)
      have hf : ContinuousOn f (apex '' D)ᶜ :=
        readNode_continuousOn hD _ _ continuous_const _ (fun _ _ ↦ continuous_const) (fun _ _ ↦ rfl)
      have he : f (apex m) = f v :=
        (hc.image f (hf.mono hsub)).subsingleton (mem_image_of_mem _ hu) (mem_image_of_mem _ hv)
      cases v with
      | base _ => simp only [readNode, decide_true, Bool.true_eq_false, f, a] at he
      | apex k => exact hne' (congrArg apex (by simpa [f, readNode, a] using he))
      | child w r => simp only [depth, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
          and_false] at hd
  have hC_base : C ⊆ range (base (B := B)) := by
    intro z hzC
    by_contra hznot
    have hnonb : ∀ b : B, z ≠ .base b := fun b hb ↦ hznot ⟨b, hb.symm⟩
    have ⟨w, hwC, hzw⟩ : ∃ w ∈ C, z ≠ w := by
      by_cases hzx : z = x
      · exact ⟨y, hy, hzx ▸ hne⟩
      · exact ⟨x, hx, hzx⟩
    by_cases hle : w.depth ≤ z.depth
    · exact nonbase hzC hwC hzw hle hnonb
    · have hwnonb : ∀ b : B, w ≠ .base b := by rintro b rfl; simp only [depth, zero_le,
        not_true_eq_false] at hle
      exact nonbase hwC hzC hzw.symm (Nat.le_of_not_ge hle) hwnonb
  obtain ⟨bx, rfl⟩ := hC_base hx
  obtain ⟨by_, rfl⟩ := hC_base hy
  have hpre : IsPreconnected (base ⁻¹' C) := by
    rw [← isClosedEmbedding_base.isInducing.isPreconnected_image,
      image_preimage_eq_of_subset hC_base]
    exact hc
  exact hne (congrArg base
    (TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy))

theorem hasCountableDispersionSet [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (SeqBridgeTree B) :=
  ⟨range apex, countable_range apex, by
    simpa only [image_univ] using isTotallyDisconnected_compl_apex (B := B) freeU.univ_mem⟩

theorem preconnectedSpace : PreconnectedSpace (SeqBridgeTree B) := by
  apply preconnectedSpace_iff_clopen.mpr
  intro V hV
  by_contra! hn
  have visit {W : Set (SeqBridgeTree B)} (hW : IsClopen W) (w : SeqBridgeTree B) (hw : w ∈ W) :
      {n : ℕ | apex n ∈ W} ∈ freeU := by
    have h := mem_freeU_of_isClopen freeU.univ_mem
      (hW.preimage ((continuous_copy w).comp continuous_subtypeVal))
      (by simpa [copy_neg] using hw)
    refine mem_of_superset h fun n ⟨_, hmem⟩ ↦ ?_
    simpa only [mem_ofPred_eq, mem_preimage, Function.comp_apply, copy_topPt] using hmem
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨n, h1, h2⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem (visit hV x hx) (visit hV.compl y hy))
  exact h2 h1

theorem biconnectedSpace [TotallyDisconnectedSpace B] : BiconnectedSpace (SeqBridgeTree B) := by
  let : PreconnectedSpace (SeqBridgeTree B) := preconnectedSpace
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot
  push Not at hnot
  rcases hnot with ⟨hSn, hTn⟩
  have hmemU {P : Set (SeqBridgeTree B)} (hP : IsPreconnected P)
      (hPn : ¬P.Subsingleton) : {n : ℕ | .apex n ∈ P} ∈ freeU := by
    by_contra hnotmem
    have hcompl : {n : ℕ | .apex n ∉ P} ∈ freeU :=
      (Ultrafilter.mem_or_compl_mem freeU {n : ℕ | .apex n ∈ P}).resolve_left hnotmem
    have hPsub : P ⊆ (apex '' {n : ℕ | .apex n ∉ P} : Set (SeqBridgeTree B))ᶜ := by
      rintro z hz ⟨n, hn, rfl⟩; exact hn hz
    exact hPn (isTotallyDisconnected_compl_apex hcompl P hPsub hP)
  obtain ⟨n, hnS, hnT⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem (hmemU hS hSn.not_subsingleton) (hmemU hT hTn.not_subsingleton))
  exact disjoint_left.mp hdisj hnS hnT

theorem exists_child_in_open_sdiff {U : Set (SeqBridgeTree B)} (hU : IsOpen U)
    {x : SeqBridgeTree B} (hx : x ∈ U) {K : Set SeqBridge.Space} (hK : IsClosed K)
    (hneg : neg ∉ K) : ∃ u : SeqBridge.Ord, child x u ∈ U ∧ u.val ∉ K := by
  have hV_open : IsOpen ((copy x ⁻¹' U) ∩ Kᶜ) := (hU.2 x).inter hK.isOpen_compl
  have hnegV : neg ∈ (copy x ⁻¹' U) ∩ Kᶜ := ⟨by simpa only [mem_preimage, copy_neg] using hx, hneg⟩
  have hmem : {n : ℕ | spine (.ofNat n) ∈ (copy x ⁻¹' U) ∩ Kᶜ} ∈ freeU :=
    UltrafilterNat.isOpen_iff.mp (hV_open.preimage continuous_spine) hnegV
  obtain ⟨n, hn⟩ := freeU.nonempty_of_mem hmem
  let u : SeqBridge.Ord :=
    ⟨slice n p,
      fun h ↦ UltrafilterNat.ofNat_ne_infty n (congrArg (fun z : SeqBridge.Space ↦ z.val.2) h),
      fun m h ↦ p_ne_q (congrArg (fun z : SeqBridge.Space ↦ z.val.1) h)⟩
  refine ⟨u, ?_, hn.2⟩
  have h1 : slice n p ∈ copy x ⁻¹' U := hn.1
  rwa [mem_preimage, show slice n p = u.val from rfl, copy_ord] at h1

/-! ### Sequential discreteness of `SeqBridgeTree B` -/

/-- A closed set of children of a single parent `w₀` obtained from an open neighbourhood `W`
of all ports of `SeqBridge.Space`. -/
private theorem isClosed_children_compl_open (w₀ : SeqBridgeTree B) {W : Set SeqBridge.Space}
    (hW : IsOpen W) (hneg : neg ∈ W) (htop : ∀ n, topPt n ∈ W) :
    IsClosed {y : SeqBridgeTree B | ∃ p : SeqBridge.Ord, y = child w₀ p ∧ p.val ∉ W} := by
  let F : Set (SeqBridgeTree B) := {y | ∃ p : SeqBridge.Ord, y = child w₀ p ∧ p.val ∉ W}
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' F = (∅ : Set B) := by
      ext b; simp only [mem_preimage, mem_empty_iff_false, iff_false]; rintro ⟨p, h, _⟩; cases h
    rw [this]; exact isClosed_empty
  · by_cases hw : w = w₀
    · subst hw
      have heq : copy w ⁻¹' F = Wᶜ := by
        ext z
        rcases bridge_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · constructor
          · rintro ⟨p, hp, _⟩
            rw [copy_neg] at hp
            have hlt := congrArg depth hp
            simp only [depth, Nat.left_eq_add, one_ne_zero] at hlt
          · intro h; exact (h hneg).elim
        · constructor
          · rintro ⟨p, hp, _⟩; rw [copy_topPt] at hp; cases hp
          · intro h; exact (h (htop n)).elim
        · rw [mem_preimage, copy_ord]
          constructor
          · rintro ⟨p', hp', hp'W⟩
            cases hp'; exact hp'W
          · intro hpW; exact ⟨p, rfl, hpW⟩
      rw [heq]; exact hW.isClosed_compl
    · refine ((Set.finite_singleton SeqBridge.neg).subset fun z hz ↦ ?_).isClosed
      rcases bridge_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
      · rfl
      · rcases hz with ⟨p, hp, _⟩; rw [copy_topPt] at hp; cases hp
      · rcases hz with ⟨p', hp', _⟩; rw [copy_ord] at hp'; cases hp'; exact (hw rfl).elim

/-- Given an injective sequence of ordinary bridge points `u` and an optional forbidden ordinary
point `q₀`, there exists an open set `W` containing `neg`, every `topPt n`, and `q₀`, that misses
infinitely many terms of `u`. -/
private theorem exists_open_ports_avoiding_frequently (u : ℕ → SeqBridge.Ord)
    (hu : Function.Injective u) (q₀ : Option SeqBridge.Ord) :
    ∃ W : Set SeqBridge.Space, IsOpen W ∧ neg ∈ W ∧ (∀ n, topPt n ∈ W) ∧
      (∀ q₁, q₀ = some q₁ → q₁.val ∈ W) ∧ ∃ᶠ k in atTop, (u k).val ∉ W := by
  classical
  by_cases hfin : (range (fun k ↦ rowIndex (u k))).Finite
  · -- Infinitely many terms lie in the same row `m₀`
    have hinf : ∃ m₀, {k : ℕ | rowIndex (u k) = m₀}.Infinite := by
      by_contra hall; push Not at hall
      have huniv : (univ : Set ℕ) = ⋃ m ∈ range (fun k ↦ rowIndex (u k)),
          {k | rowIndex (u k) = m} := by
        ext k; simp only [mem_univ, mem_iUnion, mem_range, mem_ofPred_eq, true_iff]
        exact ⟨_, ⟨k, rfl⟩, rfl⟩
      exact Set.infinite_univ (huniv ▸ hfin.biUnion fun m _ ↦ hall m)
    obtain ⟨m₀, hm₀⟩ := hinf
    let φ : ℕ → ℕ := Nat.nth (fun k ↦ rowIndex (u k) = m₀)
    have hφ_strict : StrictMono φ := Nat.nth_strictMono hm₀
    have hφ_row : ∀ j, rowIndex (u (φ j)) = m₀ := fun j ↦ Nat.nth_mem_of_infinite hm₀ j
    let y : ℕ → Z := fun j ↦ (u (φ j)).val.val.1
    have hy_inj : Function.Injective y := by
      intro j₁ j₂ heq
      have h1 : (u (φ j₁)).val = (u (φ j₂)).val := by
        rw [eq_index_slice (u (φ j₁)), eq_index_slice (u (φ j₂)), hφ_row j₁, hφ_row j₂]
        exact congrArg (slice m₀) heq
      exact hφ_strict.injective (hu (Subtype.ext h1))
    have hy_ne_q : ∀ j, y j ≠ q := fun j ↦ ordinary_coord_ne (u (φ j))
    have hnot_q : ¬ Tendsto y atTop (𝓝 q) := fun hconv ↦ by
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto y q hconv)
      exact hy_ne_q N (hN N le_rfl)
    rw [tendsto_nhds] at hnot_q; push Not at hnot_q
    obtain ⟨V₁, hV₁, hqV₁, hnotEv₁⟩ := hnot_q
    have hfreq₁ : ∃ᶠ j in atTop, y j ∉ V₁ := Filter.not_eventually.mp hnotEv₁
    obtain ⟨ψ, hψ_strict, hψ_out⟩ := extraction_of_frequently_atTop hfreq₁
    -- Possibly also cover `q₁.val.val.1` if `q₀ = some q₁`
    have hV : ∃ V : Set Z, IsOpen V ∧ q ∈ V ∧
        (∀ q₁, q₀ = some q₁ → rowIndex q₁ = m₀ → q₁.val.val.1 ∈ V) ∧
        ∃ᶠ j in atTop, y j ∉ V := by
      cases q₀ with
      | none =>
        refine ⟨V₁, hV₁, hqV₁, (fun _ h _ ↦ (Option.some_ne_none _ h.symm).elim), ?_⟩
        exact frequently_atTop.mpr fun N ↦ ⟨ψ N, hψ_strict.id_le N, hψ_out N⟩
      | some q₁ =>
        by_cases hqm : rowIndex q₁ = m₀
        · have hnot_q1 : ¬ Tendsto (y ∘ ψ) atTop (𝓝 q₁.val.val.1) := fun hconv ↦ by
            obtain ⟨N, hN⟩ := eventually_atTop.mp
              (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (y ∘ ψ) q₁.val.val.1 hconv)
            have heq : y (ψ N) = y (ψ (N + 1)) :=
              (hN N le_rfl).trans (hN (N + 1) (by omega)).symm
            exact (Nat.ne_of_lt (hψ_strict (Nat.lt_succ_self N))) (hy_inj heq)
          rw [tendsto_nhds] at hnot_q1; push Not at hnot_q1
          obtain ⟨V₂, hV₂, hq1V₂, hnotEv₂⟩ := hnot_q1
          have hfreq₂ : ∃ᶠ m in atTop, y (ψ m) ∉ V₂ := Filter.not_eventually.mp hnotEv₂
          refine ⟨V₁ ∪ V₂, hV₁.union hV₂, Or.inl hqV₁, fun q₂ hq₂ _ ↦ ?_, ?_⟩
          · cases hq₂; exact Or.inr hq1V₂
          · rw [frequently_atTop] at hfreq₂ ⊢
            intro N
            obtain ⟨m, hmN, hmOut⟩ := hfreq₂ N
            refine ⟨ψ m, hmN.trans (hψ_strict.id_le m), ?_⟩
            rintro (h1 | h2)
            · exact hψ_out m h1
            · exact hmOut h2
        · refine ⟨V₁, hV₁, hqV₁, fun q₂ hq₂ hr ↦ by cases hq₂; exact (hqm hr).elim, ?_⟩
          exact frequently_atTop.mpr fun N ↦ ⟨ψ N, hψ_strict.id_le N, hψ_out N⟩
    obtain ⟨V, hV, hqV, hq0V, hfreqV⟩ := hV
    let W : Set SeqBridge.Space := (row m₀)ᶜ ∪ slice m₀ '' V
    have hW_open : IsOpen W :=
      (isClopen_row m₀).isClosed.isOpen_compl.union ((isOpenEmbedding_slice m₀).isOpenMap _ hV)
    refine ⟨W, hW_open, Or.inl (neg_notMem_row m₀), fun n ↦ ?_, fun q₁ hq₁ ↦ ?_, ?_⟩
    · by_cases hn : n = m₀
      · subst hn; exact Or.inr ⟨q, hqV, rfl⟩
      · exact Or.inl (by simpa [topPt_mem_row] using hn)
    · by_cases hqm : rowIndex q₁ = m₀
      · refine Or.inr ⟨q₁.val.val.1, hq0V q₁ hq₁ hqm, ?_⟩
        rw [← hqm]; exact (eq_index_slice q₁).symm
      · exact Or.inl (by simpa [ordinary_mem_row] using hqm)
    · rw [frequently_atTop] at hfreqV ⊢
      intro N
      obtain ⟨j, hjN, hjOut⟩ := hfreqV N
      refine ⟨φ j, hjN.trans (hφ_strict.id_le j), ?_⟩
      rintro (hnotrow | ⟨z, hzV, hzEq⟩)
      · exact hnotrow ((ordinary_mem_row (u (φ j)) m₀).mpr (hφ_row j))
      · have hzeq : z = y j := (congrArg (fun s : SeqBridge.Space ↦ s.val.1) hzEq)
        exact hjOut (hzeq ▸ hzV)
  · -- Infinitely many distinct rows occur
    have hinf_range : (range (fun k ↦ rowIndex (u k))).Infinite := hfin
    -- Extract a subsequence with strictly increasing row indices (and avoiding `q₀`'s row)
    let bad : Set ℕ := match q₀ with | none => ∅ | some q₁ => {rowIndex q₁}
    have hbad_fin : bad.Finite := by cases q₀ <;> simp [bad]
    have hstep : ∀ N : ℕ, ∃ k ≥ N,
        rowIndex (u k) ∉ bad ∧ ∀ j < N, rowIndex (u k) ≠ rowIndex (u j) := by
      intro N
      let S : Set ℕ := bad ∪ (fun j ↦ rowIndex (u j)) '' (Set.Iio N)
      have hS_fin : S.Finite := hbad_fin.union ((Set.finite_lt_nat N).image _)
      obtain ⟨m, ⟨k, rfl⟩, hmS⟩ := (hinf_range.sdiff hS_fin).nonempty
      refine ⟨k, ?_, fun h ↦ hmS (Or.inl h), fun j hj heq ↦ hmS (Or.inr ⟨j, hj, heq.symm⟩)⟩
      by_contra hlt; push Not at hlt
      exact hmS (Or.inr ⟨k, hlt, rfl⟩)
    -- Build strictly increasing indices with pairwise distinct rows outside `bad`
    let idx : ℕ → ℕ := Nat.rec (hstep 0).choose fun n prev ↦ (hstep (prev + 1)).choose
    have hidx_gt : ∀ n, idx n < idx (n + 1) := fun n ↦ (hstep (idx n + 1)).choose_spec.1
    have hidx_strict : StrictMono idx := strictMono_nat_of_lt_succ hidx_gt
    have hidx_notbad : ∀ n, rowIndex (u (idx n)) ∉ bad := fun n ↦ by
      cases n with
      | zero => exact (hstep 0).choose_spec.2.1
      | succ n => exact (hstep (idx n + 1)).choose_spec.2.1
    have hidx_inj : Function.Injective (fun n ↦ rowIndex (u (idx n))) := by
      intro n₁ n₂ heq
      wlog hlt : n₁ < n₂ generalizing n₁ n₂
      · rcases eq_or_lt_of_le (not_lt.mp hlt) with rfl | hgt
        · rfl
        · exact (this heq.symm hgt).symm
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      have hspec := (hstep (idx (n₁ + m) + 1)).choose_spec.2.2 (idx n₁)
        (Nat.lt_succ_of_le (hidx_strict.monotone (Nat.le_add_right n₁ m)))
      exact (hspec heq.symm).elim
    -- Split the even and odd indices; at least one has complement in `freeU`
    let E : Set ℕ := (fun n ↦ rowIndex (u (idx (2 * n)))) '' univ
    let O : Set ℕ := (fun n ↦ rowIndex (u (idx (2 * n + 1)))) '' univ
    have hdisj : Disjoint E O := by
      rw [Set.disjoint_left]
      rintro _ ⟨a, _, rfl⟩ ⟨b, _, heq⟩
      have := @hidx_inj (2 * b + 1) (2 * a) heq
      omega
    have hA_ex : ∃ (A : Set ℕ) (f : ℕ → ℕ), Aᶜ ∈ freeU ∧ StrictMono f ∧
        (∀ n, rowIndex (u (f n)) ∈ A) ∧ (∀ n, rowIndex (u (f n)) ∉ bad) ∧
        Function.Injective (fun n ↦ rowIndex (u (f n))) := by
      by_cases hE : E ∈ freeU
      · refine ⟨O, fun n ↦ idx (2 * n + 1), mem_of_superset hE hdisj.subset_compl_right,
          hidx_strict.comp (show StrictMono (fun n ↦ 2 * n + 1) from fun a b h ↦ by
            dsimp only; omega),
          fun n ↦ ⟨n, trivial, rfl⟩, fun n ↦ hidx_notbad (2 * n + 1), fun a b h ↦ by
            have := @hidx_inj (2 * a + 1) (2 * b + 1) h
            omega⟩
      · refine ⟨E, fun n ↦ idx (2 * n), (Ultrafilter.mem_or_compl_mem freeU E).resolve_left hE,
          hidx_strict.comp (show StrictMono (fun n ↦ 2 * n) from fun a b h ↦ by
            dsimp only; omega),
          fun n ↦ ⟨n, trivial, rfl⟩, fun n ↦ hidx_notbad (2 * n), fun a b h ↦ by
            have := @hidx_inj (2 * a) (2 * b) h
            omega⟩
    obtain ⟨A, f, hAc, hf_strict, hfA, hf_notbad, hf_inj⟩ := hA_ex
    -- Exclude only the single point `u (f n)` on row `rowIndex (u (f n))`
    let excl : Set SeqBridge.Space := range (fun n ↦ (u (f n)).val)
    let W : Set SeqBridge.Space := keep Aᶜ ∪ ⋃ m ∈ A, (row m \ excl)
    have hrow_open : ∀ m ∈ A, IsOpen (row m \ excl) := fun m _ ↦ by
      have hfin_inter : (row m ∩ excl).Finite := by
        by_cases hex : ∃ n, rowIndex (u (f n)) = m
        · obtain ⟨n, hn⟩ := hex
          refine (Set.finite_singleton (u (f n)).val).subset ?_
          rintro x ⟨hxm, k, rfl⟩
          have hk : rowIndex (u (f k)) = m := (ordinary_mem_row (u (f k)) m).mp hxm
          rw [hf_inj (hk.trans hn.symm)]; rfl
        · refine Set.finite_empty.subset ?_
          rintro x ⟨hxm, k, rfl⟩
          exact hex ⟨k, (ordinary_mem_row (u (f k)) m).mp hxm⟩
      have heq : row m \ excl = row m \ (row m ∩ excl) := by
        ext x; simp only [Set.mem_sdiff, mem_inter_iff]; tauto
      rw [heq]
      exact (isClopen_row m).isOpen.sdiff hfin_inter.isClosed
    have hW_open : IsOpen W := (isClopen_keep hAc).isOpen.union (isOpen_biUnion hrow_open)
    refine ⟨W, hW_open, Or.inl trivial, fun m ↦ ?_, fun q₁ hq₁ ↦ ?_, ?_⟩
    · by_cases hm : m ∈ A
      · refine Or.inr (mem_iUnion₂.mpr ⟨m, hm, by simp, ?_⟩)
        rintro ⟨n, hn⟩; exact (u (f n)).property.2 m hn
      · exact Or.inl hm
    · by_cases hm : rowIndex q₁ ∈ A
      · refine Or.inr (mem_iUnion₂.mpr ⟨rowIndex q₁, hm, (ordinary_mem_row q₁ _).mpr rfl, ?_⟩)
        rintro ⟨n, hn⟩
        have hn' : (u (f n)).val = q₁.val := hn
        have h1 : (u (f n)).val ∈ row (rowIndex q₁) := by
          rw [hn']; exact (ordinary_mem_row q₁ _).mpr rfl
        have hr : rowIndex (u (f n)) = rowIndex q₁ := (ordinary_mem_row (u (f n)) _).mp h1
        exact hf_notbad n (by simp [bad, hq₁, hr])
      · exact Or.inl ((ordinary_mem_keep q₁ Aᶜ).mpr hm)
    · rw [frequently_atTop]
      intro N
      refine ⟨f N, hf_strict.id_le N, ?_⟩
      rintro (hkeep | hrow)
      · exact ((ordinary_mem_keep (u (f N)) Aᶜ).mp hkeep) (hfA N)
      · obtain ⟨m, _, _, hnot⟩ := mem_iUnion₂.mp hrow
        exact hnot ⟨N, rfl⟩

theorem sequentiallyDiscreteSpace [T1Space B] [SequentiallyDiscreteSpace B] :
    SequentiallyDiscreteSpace (SeqBridgeTree B) := by
  classical
  have : T1Space (SeqBridgeTree B) := t1Space
  refine ⟨fun u x hconv ↦ ?_⟩
  by_contra hnot
  have hfreq : ∃ᶠ n in atTop, u n ≠ x := by
    simpa only [Filter.not_eventually] using hnot
  obtain ⟨φ₀, hφ₀_strict, hφ₀_ne⟩ := extraction_of_frequently_atTop hfreq
  -- Extract a pairwise-distinct subsequence `v` converging to `x` with `v n ≠ x`
  have hfin_pre : ∀ y ≠ x, {n : ℕ | u (φ₀ n) = y}.Finite := fun y hy ↦ by
    have hopen : IsOpen ({y}ᶜ : Set (SeqBridgeTree B)) := isClosed_singleton.isOpen_compl
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((hconv.comp hφ₀_strict.tendsto_atTop) (hopen.mem_nhds (Ne.symm hy)))
    exact (Set.finite_lt_nat N).subset fun n hn ↦ by
      by_contra hge; exact hN n (not_lt.mp hge) hn
  have hstep : ∀ N : ℕ, ∃ k ≥ N, ∀ j < N, u (φ₀ k) ≠ u (φ₀ j) := by
    intro N
    have hfin : (⋃ j < N, {k | u (φ₀ k) = u (φ₀ j)}).Finite :=
      (Set.finite_lt_nat N).biUnion fun j _ ↦ hfin_pre _ (hφ₀_ne j)
    obtain ⟨k, hk⟩ := (Set.infinite_univ.sdiff (hfin.union (Set.finite_lt_nat N))).nonempty
    refine ⟨k, not_lt.mp fun h ↦ hk.2 (Or.inr h), fun j hj heq ↦
      hk.2 (Or.inl (mem_iUnion₂.mpr ⟨j, hj, heq⟩))⟩
  let ψ : ℕ → ℕ := Nat.rec (hstep 0).choose fun n prev ↦ (hstep (prev + 1)).choose
  have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun n ↦ (hstep (ψ n + 1)).choose_spec.1
  let v : ℕ → SeqBridgeTree B := fun n ↦ u (φ₀ (ψ n))
  have hv_conv : Tendsto v atTop (𝓝 x) :=
    (hconv.comp hφ₀_strict.tendsto_atTop).comp hψ_strict.tendsto_atTop
  have hv_ne : ∀ n, v n ≠ x := fun n ↦ hφ₀_ne (ψ n)
  have hv_inj : Function.Injective v := by
    intro n₁ n₂ heq
    wlog hlt : n₁ < n₂ generalizing n₁ n₂
    · rcases eq_or_lt_of_le (not_lt.mp hlt) with rfl | hgt
      · rfl
      · exact (this heq.symm hgt).symm
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hlt
    exact ((hstep (ψ (n₁ + m) + 1)).choose_spec.2 (ψ n₁)
      (Nat.lt_succ_of_le (hψ_strict.monotone (Nat.le_add_right n₁ m))) heq.symm).elim
  -- Helper: a closed set `F` missing `x` cannot contain infinitely many `v n`
  have hno_closed : ∀ F : Set (SeqBridgeTree B), IsClosed F → x ∉ F →
      ¬ (∃ᶠ n in atTop, v n ∈ F) := fun F hF hxF hfv ↦ by
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hv_conv (hF.isOpen_compl.mem_nhds hxF))
    obtain ⟨n, hnN, hnF⟩ := frequently_atTop.mp hfv N
    exact hN n hnN hnF
  -- Case 1: infinitely many apexes
  by_cases hapex : ∃ᶠ n in atTop, v n ∈ range apex
  · let F := range v ∩ range apex
    have hF_closed : IsClosed F := by
      have heq : F = apex '' (apex ⁻¹' F) := by
        rw [image_preimage_eq_inter_range, inter_eq_left.mpr inter_subset_right]
      rw [heq]; exact isClosed_apex_image _
    exact hno_closed F hF_closed (fun h ↦ by obtain ⟨n, hn⟩ := h.1; exact hv_ne n hn)
      (hapex.mono fun n hn ↦ ⟨mem_range_self n, hn⟩)
  -- Case 2: infinitely many base points
  by_cases hbase : ∃ᶠ n in atTop, v n ∈ range base
  · obtain ⟨θ, hθ_strict, hθ_base⟩ := extraction_of_frequently_atTop hbase
    choose b hb using hθ_base
    have hb_inj : Function.Injective b := fun i j h ↦
      hθ_strict.injective (hv_inj ((hb i).symm.trans ((congrArg base h).trans (hb j))))
    cases x with
    | apex _ | child _ _ =>
      exact hno_closed (range base) isClosedEmbedding_base.isClosed_range
        (by rintro ⟨b', hb'⟩; cases hb') hbase
    | base b₀ =>
      have hnot : ¬ Tendsto b atTop (𝓝 b₀) := fun hbc ↦ by
        obtain ⟨N, hN⟩ := eventually_atTop.mp
          (SequentiallyDiscreteSpace.eventually_eq_of_tendsto b b₀ hbc)
        exact Nat.ne_of_lt (Nat.lt_succ_self N)
          (hb_inj ((hN N le_rfl).trans (hN (N + 1) (by omega)).symm))
      rw [tendsto_nhds] at hnot; push Not at hnot
      obtain ⟨V, hV, hb₀V, hnotEv⟩ := hnot
      have hfreqV : ∃ᶠ k in atTop, b k ∉ V := Filter.not_eventually.mp hnotEv
      refine hno_closed (base '' Vᶜ) (isClosedEmbedding_base.isClosedMap _ hV.isClosed_compl)
        (fun ⟨b', hb', heq⟩ ↦ hb' (base_injective heq ▸ hb₀V)) ?_
      rw [frequently_atTop] at hfreqV ⊢
      intro N
      obtain ⟨k, hkN, hkV⟩ := hfreqV N
      exact ⟨θ k, hkN.trans (hθ_strict.id_le k), b k, hkV, hb k⟩
  -- Case 3: eventually all `v n` are children
  rw [Filter.not_frequently] at hapex hbase
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp (hapex.and hbase)
  let vc : ℕ → SeqBridgeTree B × SeqBridge.Ord := fun k ↦
    match h : v (N₀ + k) with
    | .child w p => (w, p)
    | .apex m => absurd ⟨m, h.symm⟩ (hN₀ (N₀ + k) (Nat.le_add_right _ _)).1
    | .base b => absurd ⟨b, h.symm⟩ (hN₀ (N₀ + k) (Nat.le_add_right _ _)).2
  have hvc_eq : ∀ k, v (N₀ + k) = child (vc k).1 (vc k).2 := fun k ↦ by
    dsimp only [vc]
    split
    · assumption
    · rename_i m hm; exact (absurd ⟨m, hm.symm⟩ (hN₀ (N₀ + k) (Nat.le_add_right _ _)).1)
    · rename_i b hb; exact (absurd ⟨b, hb.symm⟩ (hN₀ (N₀ + k) (Nat.le_add_right _ _)).2)
  by_cases hpar_fin : (range (fun k ↦ (vc k).1)).Finite
  · -- Subcase 3a: infinitely many share a single parent `w₀`
    have hinf_w : ∃ w₀, {k : ℕ | (vc k).1 = w₀}.Infinite := by
      by_contra hall; push Not at hall
      have huniv : (univ : Set ℕ) = ⋃ w ∈ range (fun k ↦ (vc k).1), {k | (vc k).1 = w} := by
        ext k; simp only [mem_univ, mem_iUnion, mem_range, mem_ofPred_eq, true_iff]
        exact ⟨_, ⟨k, rfl⟩, rfl⟩
      exact Set.infinite_univ (huniv ▸ hpar_fin.biUnion fun w _ ↦ hall w)
    obtain ⟨w₀, hw₀⟩ := hinf_w
    let θ : ℕ → ℕ := Nat.nth (fun k ↦ (vc k).1 = w₀)
    have hθ_strict : StrictMono θ := Nat.nth_strictMono hw₀
    have hθ_par : ∀ j, (vc (θ j)).1 = w₀ := fun j ↦ Nat.nth_mem_of_infinite hw₀ j
    let uord : ℕ → SeqBridge.Ord := fun j ↦ (vc (θ j)).2
    have huord_inj : Function.Injective uord := fun j₁ j₂ heq ↦ by
      have heq' : (vc (θ j₁)).2 = (vc (θ j₂)).2 := heq
      have h1 : v (N₀ + θ j₁) = v (N₀ + θ j₂) := by
        rw [hvc_eq, hvc_eq, hθ_par j₁, hθ_par j₂, heq']
      have h2 := hv_inj h1
      exact hθ_strict.injective (by omega)
    let q₀ : Option SeqBridge.Ord :=
      match x with
      | .child w q₁ => if w = w₀ then some q₁ else none
      | _ => none
    obtain ⟨W, hW, hnegW, htopW, hq0W, hfreqW⟩ :=
      exists_open_ports_avoiding_frequently uord huord_inj q₀
    let F : Set (SeqBridgeTree B) := {y | ∃ p : SeqBridge.Ord, y = child w₀ p ∧ p.val ∉ W}
    have hF_closed : IsClosed F := isClosed_children_compl_open w₀ hW hnegW htopW
    have hxF : x ∉ F := by
      rintro ⟨p, hx_eq, hpW⟩
      subst hx_eq
      exact hpW (hq0W p (by simp [q₀]))
    refine hno_closed F hF_closed hxF ?_
    rw [frequently_atTop] at hfreqW ⊢
    intro N
    obtain ⟨j, hjN, hjW⟩ := hfreqW N
    refine ⟨N₀ + θ j, (hjN.trans (hθ_strict.id_le j)).trans (Nat.le_add_left _ _), uord j, ?_, hjW⟩
    rw [hvc_eq, hθ_par j]
  · -- Subcase 3b: infinitely many pairwise distinct parents
    have hinf_par : (range (fun k ↦ (vc k).1)).Infinite := hpar_fin
    have hstepP : ∀ N : ℕ, ∃ k ≥ N, ∀ j < N, (vc k).1 ≠ (vc j).1 := by
      intro N
      have hfin : ((fun j ↦ (vc j).1) '' Set.Iio N).Finite := (Set.finite_lt_nat N).image _
      obtain ⟨w, ⟨k, rfl⟩, hw⟩ := (hinf_par.sdiff hfin).nonempty
      refine ⟨k, ?_, fun j hj heq ↦ hw ⟨j, hj, heq.symm⟩⟩
      by_contra hlt; push Not at hlt
      exact hw ⟨k, hlt, rfl⟩
    let θ : ℕ → ℕ := Nat.rec (hstepP 0).choose fun n prev ↦ (hstepP (prev + 1)).choose
    have hθ_strict : StrictMono θ :=
      strictMono_nat_of_lt_succ fun n ↦ (hstepP (θ n + 1)).choose_spec.1
    have hθ_inj : Function.Injective (fun n ↦ (vc (θ n)).1) := by
      intro n₁ n₂ heq
      wlog hlt : n₁ < n₂ generalizing n₁ n₂
      · rcases eq_or_lt_of_le (not_lt.mp hlt) with rfl | hgt
        · rfl
        · exact (this heq.symm hgt).symm
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      exact ((hstepP (θ (n₁ + m) + 1)).choose_spec.2 (θ n₁)
        (Nat.lt_succ_of_le (hθ_strict.monotone (Nat.le_add_right n₁ m))) heq.symm).elim
    let F : Set (SeqBridgeTree B) := range (fun n ↦ v (N₀ + θ n))
    have hF_closed : IsClosed F := by
      rw [isClosed_iff]
      refine ⟨?_, fun w ↦ ?_⟩
      · have : base ⁻¹' F = (∅ : Set B) := by
          ext b; simp only [mem_preimage, mem_empty_iff_false, iff_false]
          rintro ⟨n, hn⟩; dsimp only at hn; rw [hvc_eq] at hn; cases hn
        rw [this]; exact isClosed_empty
      · have hfin_sub : (copy w ⁻¹' F).Finite := by
          by_cases hex : ∃ n, (vc (θ n)).1 = w
          · obtain ⟨n, hn⟩ := hex
            refine ((Set.finite_singleton SeqBridge.neg).union
              (Set.finite_singleton (vc (θ n)).2.val)).subset fun z hz ↦ ?_
            rcases bridge_cases z with rfl | ⟨m, rfl⟩ | ⟨p, rfl⟩
            · exact Or.inl rfl
            · rcases hz with ⟨k, hk⟩; dsimp only at hk; rw [copy_topPt, hvc_eq] at hk; cases hk
            · rcases hz with ⟨k, hk⟩
              dsimp only at hk; rw [copy_ord, hvc_eq] at hk
              cases hk
              have hkn : k = n := hθ_inj hn.symm
              subst hkn; exact Or.inr rfl
          · refine (Set.finite_singleton SeqBridge.neg).subset fun z hz ↦ ?_
            rcases bridge_cases z with rfl | ⟨m, rfl⟩ | ⟨p, rfl⟩
            · rfl
            · rcases hz with ⟨k, hk⟩; dsimp only at hk; rw [copy_topPt, hvc_eq] at hk; cases hk
            · rcases hz with ⟨k, hk⟩
              dsimp only at hk; rw [copy_ord, hvc_eq] at hk; cases hk
              exact (hex ⟨k, rfl⟩).elim
        exact hfin_sub.isClosed
    refine hno_closed F hF_closed (fun ⟨n, hn⟩ ↦ hv_ne (N₀ + θ n) hn) ?_
    rw [frequently_atTop]
    intro N
    exact ⟨N₀ + θ N, (hθ_strict.id_le N).trans (Nat.le_add_left _ _), ⟨N, rfl⟩⟩

end SeqBridgeTree

end TopologyByExample
