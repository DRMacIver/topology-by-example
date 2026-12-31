/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StarCovering
public import TopologyByExample.Spaces.LabelledLevels
import Mathlib.Analysis.Real.Cardinality

/-!
# Isolated points joined by a shared tail

At each label in I × ℕ put an isolated point and a block of points
in its closure. The isolated points over a fixed element of I form
a sequence converging to every block point. The type A indexes extra
limits whose neighbourhoods contain all sufficiently high levels.
Use a single such apex for real labels and none for the wider version.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SharedTailBridges

/-- Optional apices, an isolated point at each label and a block indexed by B. -/
inductive Point {I : Type} (A : Type) (o : I) (B : Type)
  | apex (a : A)
  | tip (i : I × ℕ)
  | base (i : I × ℕ) (b : B)

open Point

/-- The space with a single apex and real rows. -/
abbrev Space (B : Type) := Point Unit (0 : ℝ) B

variable {I A B : Type} {o : I}

instance : Nontrivial (Point A o B) :=
  ⟨tip (o, 0), tip (o, 1), by simp⟩

/-- A label for each block and its tip, with a separate label for the apex. -/
def label : Point A o B → A ⊕ I × ℕ
  | apex a => .inl a
  | tip i | base i _ => .inr i

/-- The isolated levels have positive height, all remaining points height zero. -/
def height : Point A o B → ℕ
  | tip i => i.2 + 1
  | _ => 0

/-- The sequence shared by the nonisolated points. -/
def spine (m : ℕ) : Point A o B := tip (o, m)

/-- The apex sees all high levels. Each block sees its own tip and a tail of the spine. -/
def basic (x : Point A o B) (k : ℕ) : Set (Point A o B) :=
  match x with
  | apex a => insert (apex a) {y | k < height y}
  | tip i => {tip i}
  | base i _ => {y | label y = .inr i} ∪ spine '' Ici k

theorem mem_basic (x : Point A o B) (k : ℕ) : x ∈ basic x k := by
  cases x
  · exact Or.inl rfl
  · exact rfl
  · exact Or.inl rfl

private theorem basic_mono {x : Point A o B} {k l : ℕ} (h : k ≤ l) :
    basic x l ⊆ basic x k := by
  cases x
  · exact insert_subset_insert (fun _ hy ↦ lt_of_le_of_lt h hy)
  · exact subset_rfl
  · exact union_subset_union_right _ (image_mono (Ici_subset_Ici.mpr h))

instance : TopologicalSpace (Point A o B) where
  IsOpen U := ∀ x ∈ U, ∃ k, basic x k ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono (le_max_left _ _)).trans hm)
      ((basic_mono (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨k, hk⟩ := h U hu x hxu
    exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_basic (x : Point A o B) (k : ℕ) : IsOpen (basic x k) := by
  intro y hy
  refine ⟨k, ?_⟩
  cases y with
  | tip i => exact singleton_subset_iff.mpr hy
  | apex a =>
    cases x <;> simp_all [basic, height, label, spine]
  | base i b =>
    cases x with
    | apex _ => simp [basic, height] at hy
    | tip j => cases hy
    | base j c =>
      rcases hy with h | ⟨m, _, h⟩
      · obtain rfl : i = j := Sum.inr.inj h
        exact subset_rfl
      cases h

theorem basic_mem_nhds (x : Point A o B) (k : ℕ) : basic x k ∈ 𝓝 x :=
  (isOpen_basic x k).mem_nhds (mem_basic x k)

theorem hasBasis_nhds (x : Point A o B) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, fun ⟨k, _, h⟩ ↦ mem_of_superset (basic_mem_nhds x k) h⟩⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨k, hk⟩ := ho x hx
  exact ⟨k, trivial, hk.trans hv⟩

instance : FirstCountableTopology (Point A o B) :=
  ⟨fun x ↦ (hasBasis_nhds x).isCountablyGenerated⟩

theorem isOpen_tip (i : I × ℕ) : IsOpen ({tip i} : Set (Point A o B)) :=
  isOpen_basic (tip i) 0

private theorem label_or_height {x y : Point A o B} {k : ℕ} (hy : y ∈ basic x k) :
    label y = label x ∨ k < height y := by
  cases x with
  | apex _ =>
    rcases hy with rfl | h
    · exact Or.inl rfl
    exact Or.inr h
  | tip i =>
    cases hy
    exact Or.inl rfl
  | base i b =>
    rcases hy with h | ⟨m, hm, rfl⟩
    · exact Or.inl h
    exact Or.inr (Nat.lt_succ_of_le hm)

/-- A chosen representative of height zero for each label. -/
def anchor (b : B) : A ⊕ I × ℕ → Point A o B
  | .inl a => apex a
  | .inr i => base i b

theorem specializes_anchor (b : B) (x : Point A o B) : x ⤳ anchor b (label x) := by
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨k, hk⟩ := ho _ hx
  apply hk
  cases x <;> exact Or.inl rfl

private theorem spine_mem_basic (b : B) (l : A ⊕ I × ℕ) {k m : ℕ} (hm : k ≤ m) :
    spine m ∈ basic (anchor (o := o) b l) k := by
  cases l
  · exact Or.inr (Nat.lt_succ_of_le hm)
  · exact Or.inr (mem_image_of_mem _ hm)

theorem tendsto_spine (b : B) (l : A ⊕ I × ℕ) :
    Tendsto spine atTop (𝓝 (anchor (o := o) b l)) := by
  apply (hasBasis_nhds _).tendsto_right_iff.mpr
  intro k _
  exact (eventually_ge_atTop k).mono fun _ hm ↦ spine_mem_basic _ _ hm

/-- Every real-valued continuous function agrees at the limits of the spine,
then agrees at their generalizations. -/
instance [Nonempty B] : StronglyConnectedSpace (Point A o B) where
  apply_eq_apply f x y := by
    let b := Classical.arbitrary B
    have h (l : A ⊕ I × ℕ) :
        Tendsto (f ∘ spine) atTop (𝓝 (f (anchor b l))) :=
      (f.continuous.tendsto _).comp (tendsto_spine b l)
    exact ((specializes_anchor b x).map f.continuous).eq.trans
      ((tendsto_nhds_unique (h _) (h _)).trans
        ((specializes_anchor b y).map f.continuous).eq.symm)

theorem dense_tips : Dense (range (tip : I × ℕ → Point A o B)) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  obtain ⟨k, hk⟩ := ho _ hx
  cases x with
  | apex _ => exact ⟨tip (o, k), hk (Or.inr (Nat.lt_succ_self k)), mem_range_self _⟩
  | tip i => exact ⟨tip i, hx, mem_range_self _⟩
  | base i b => exact ⟨tip i, hk (Or.inl rfl), mem_range_self _⟩

theorem denseIsolatedPoints : DenseIsolatedPoints (Point A o B) :=
  dense_tips.mono (range_subset_iff.mpr fun i ↦ isOpen_tip i)

/-- The real rows give a dense set indexed by the product of ℝ and ℕ. -/
theorem smallDensity : Cardinals.density (Space B) ≤ 𝔠 := by
  refine (Cardinals.density_le_iff aleph0_le_continuum).mpr
    ⟨_, dense_tips, mk_range_le.trans ?_⟩
  rw [mk_prod, mk_real, mk_nat, lift_id, lift_id, continuum_mul_aleph0]

/-- The spine itself has full star for every open cover. -/
theorem stronglyStarLindelof [Nonempty B] :
    StarCover.StronglyStarLindelof (Point A o B) := by
  intro U ho hu
  refine ⟨range spine, countable_range _, eq_univ_of_forall fun x ↦ ?_⟩
  let b := Classical.arbitrary B
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp
    (show anchor b (label x) ∈ ⋃₀ U by rw [hu]; exact mem_univ _)
  obtain ⟨k, hk⟩ := ho V hv _ hx
  exact StarCover.mem_star.mpr ⟨V, hv,
    specializes_iff_forall_open.mp (specializes_anchor b x) _ (ho V hv) hx,
    spine k, mem_range_self _, hk (spine_mem_basic b _ le_rfl)⟩

/-- Each neighbourhood of the apex contains an uncountable level of isolated points. -/
theorem not_locallyCCC : ¬ LocallyCCCSpace (Space B) := by
  intro h
  obtain ⟨U, hu, hc⟩ := h.out (apex ())
  obtain ⟨k, _, hk⟩ := (hasBasis_nhds _).mem_iff.mp hu
  let P (r : ℝ) : Set U := Subtype.val ⁻¹' {tip (r, k)}
  have hn (r : ℝ) : (P r).Nonempty :=
    ⟨⟨tip (r, k), hk (Or.inr (Nat.lt_succ_self k))⟩, rfl⟩
  have he {r s : ℝ} {x : U} (hr : x ∈ P r) (hs : x ∈ P s) : r = s :=
    congrArg Prod.fst (tip.inj ((show x.val = tip (r, k) from hr).symm.trans hs))
  have hi : Function.Injective P := by
    intro r s hrs
    obtain ⟨x, hx⟩ := hn r
    exact he hx (hrs ▸ hx)
  have hd : (range P).PairwiseDisjoint id := by
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
    exact disjoint_left.mpr fun _ hr hs ↦ hne (congrArg P (he hr hs))
  have hp := hc (range P) (forall_mem_range.mpr fun r ↦
    ⟨(isOpen_tip _).preimage continuous_subtypeVal, hn r⟩) hd
  exact not_countable_univ (α := ℝ) (by simpa only [preimage_range] using hp.preimage hi)

private theorem near (x : Point A o B) (k : ℕ) :
    {y | label y = label x ∨ k < height y} ∈ 𝓝 x :=
  mem_of_superset (basic_mem_nhds x k) fun _ hy ↦ label_or_height hy

private theorem isolated (x : Point A o B) (h : 0 < height x) :
    IsOpen ({x} : Set (Point A o B)) := by
  cases x with
  | tip i => exact isOpen_tip i
  | apex _ | base _ _ => exact (Nat.not_lt_zero _ h).elim

/-- At each height the cells form a discrete family. -/
instance : SigmaLocallyFiniteNetwork (Point A o B) := by
  apply LabelledLevels.network label height near
  intro x y hl hh
  refine specializes_iff_forall_open.mpr fun U ho hx ↦ ?_
  obtain ⟨k, hk⟩ := ho _ hx
  apply hk
  cases x with
  | base i b => exact Or.inl hl
  | apex a =>
    cases y with
    | apex b => exact Or.inl (congrArg apex (Sum.inl.inj hl))
    | tip _ | base _ _ => cases hl
  | tip i =>
    cases y with
    | tip j => exact congrArg tip (Sum.inr.inj hl)
    | apex _ | base _ _ => simp [height] at hh

instance [Nonempty B] : CountablyMetacompactSpace (Point A o B) :=
  LabelledLevels.countablyMetacompact label height near isolated
    (anchor (Classical.arbitrary B)) (specializes_anchor _)

/-- Single blocks and the apex are closed. The tips are open. -/
theorem tHalf : THalfSpace (Point A o Unit) := by
  apply LabelledLevels.tHalf label height near isolated
  intro x hx y hy hl
  change height x = 0 at hx
  change height y = 0 at hy
  cases x <;> cases y <;> simp_all [height, label]

/-- Away from the apex each point has a distinct specialization in the doubled space. -/
theorem limitPointCompact : ∀ S : Set (Space Bool), S.Infinite → ∃ z, AccPt z (𝓟 S) := by
  intro S hs
  obtain ⟨x, hx, hne⟩ := hs.exists_notMem_finite (finite_singleton (apex ()))
  have ha : ∃ b : Bool, x ≠ anchor b (label x) := by
    cases x with
    | apex _ => exact (hne rfl).elim
    | tip i => exact ⟨false, by simp [label, anchor]⟩
    | base i b => exact ⟨!b, by cases b <;> simp [label, anchor]⟩
  obtain ⟨b, hb⟩ := ha
  refine ⟨anchor b (label x), accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  exact ⟨x, ⟨specializes_iff_pure.mp (specializes_anchor b x) hu, hx⟩, hb⟩

end TopologyByExample.SharedTailBridges
