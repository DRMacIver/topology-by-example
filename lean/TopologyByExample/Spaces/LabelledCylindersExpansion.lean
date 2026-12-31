/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylindersLayers
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.Refinements
import Mathlib.Topology.Baire.Lemmas

/-!
# Obstructions to local countability of open refinements

Consider any choice of open neighbourhoods for the points that split in the
first letter. Even after partitioning these neighbourhoods into countably many
classes, some class fails local countability on a nonempty open set of words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.LabelledCylinders

/-- A point-finite open family on a Baire space is locally finite at every point
of a dense open set. -/
theorem dense_local_finite {X I : Type*} [TopologicalSpace X] [BaireSpace X]
    (U : I → Set X) (ho : ∀ i, IsOpen (U i)) (hf : ∀ x, {i | x ∈ U i}.Finite) :
    ∃ G : Set X, IsOpen G ∧ Dense G ∧
      ∀ x ∈ G, ∃ V ∈ 𝓝 x, {i | (V ∩ U i).Nonempty}.Finite := by
  classical
  let G := {x : X | ∃ V, x ∈ V ∧ IsOpen V ∧ {i | (V ∩ U i).Nonempty}.Finite}
  refine ⟨G, isOpen_iff_mem_nhds.mpr ?_, ?_, ?_⟩
  · rintro x ⟨V, hx, hv, h⟩
    exact mem_of_superset (hv.mem_nhds hx) fun y hy ↦ ⟨V, hy, hv, h⟩
  · let indices (x : X) := (hf x).toFinset
    have mem (x : X) (i : I) : i ∈ indices x ↔ x ∈ U i := (hf x).mem_toFinset
    let E (n : ℕ) := {x | (indices x).card = n}
    have he : ⋃ n, closure (E n) = univ := eq_univ_of_forall fun x ↦
      mem_iUnion.mpr ⟨(indices x).card, subset_closure (show x ∈ E _ from rfl)⟩
    apply dense_iff_inter_open.mpr
    intro W hw hw'
    obtain ⟨y, hy, hy'⟩ := (dense_iUnion_interior_of_closed
      (fun _ ↦ isClosed_closure) he).inter_open_nonempty W hw hw'
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy'
    obtain ⟨x, ⟨hx, hx'⟩, hxn⟩ := mem_closure_iff.mp (interior_subset hn)
      _ (hw.inter isOpen_interior) ⟨hy, hn⟩
    let V := interior (closure (E n)) ∩ ⋂ i ∈ indices x, U i
    have hv : IsOpen V := isOpen_interior.inter (isOpen_biInter_finset fun i _ ↦ ho i)
    refine ⟨x, hx, V, ⟨hx', mem_iInter₂.mpr fun i hi ↦ (mem x i).mp hi⟩, hv,
      (hf x).subset ?_⟩
    rintro i ⟨z, hz, hzi⟩
    obtain ⟨w, ⟨hwv, hwi⟩, hwn⟩ := mem_closure_iff.mp (interior_subset hz.1)
      _ (hv.inter (ho i)) ⟨hz, hzi⟩
    have hle : indices x ⊆ indices w := fun j hj ↦
      (mem w j).mpr (mem_iInter₂.mp hwv.2 j hj)
    have heq := Finset.eq_of_subset_of_card_le hle
      ((show (indices w).card = n from hwn).trans (show (indices x).card = n from hxn).symm).le
    exact (mem x i).mp (heq.symm ▸ (mem w i).mpr hwi)
  · rintro x ⟨V, hx, hv, h⟩
    exact ⟨V, hv.mem_nhds hx, h⟩

variable {ι : Type} [Infinite ι]

open Space

private def starts : Space ι → Set (Letter ι)
  | ordinary _ => ∅
  | added r => r.val.first

private theorem countable_starts (p : Space ι) : (starts p).Countable := by
  cases p with
  | ordinary _ => exact countable_empty
  | added _ => exact countable_range _

/-- Expansion members from the first k+1 classes meeting the specified cylinder. -/
def meetings (U : fringe ι → Set (Space ι)) (f : fringe ι → ℕ) (k : ℕ)
    (d : Word ι) (m : ℕ) : Set (fringe ι) :=
  {p | f p ≤ k ∧ ∃ e ∈ cylinder d m, ordinary e ∈ U p}

/-- Every dense set of words contains a point at which a finite initial segment
of the classes fails local countability. -/
theorem expansion (U : fringe ι → Set (Space ι)) (ho : ∀ p, IsOpen (U p))
    (hp : ∀ p, p.val ∈ U p) (f : fringe ι → ℕ) {G : Set (Word ι)} (hg : Dense G) :
    ∃ d ∈ G, ∃ k, ∀ m, ¬(meetings U f k d m).Countable := by
  classical
  by_contra! h
  let A := {s : Set (Letter ι) // s.Countable}
  have step (k : ℕ) (s : A) : ∃ (d : Word ι) (m : ℕ),
      d 0 ∉ s.val ∧ (meetings U f k d m).Countable := by
    obtain ⟨a, ha⟩ := not_forall.mp (fun h ↦ not_countable_univ (α := Letter ι)
      (s.property.mono fun x _ ↦ h x))
    let w : Word ι := fun _ ↦ a
    obtain ⟨d, hd, hd'⟩ := hg.inter_open_nonempty _ (isOpen_cylinder _ w 1)
      ⟨w, self_mem_cylinder _ _⟩
    obtain ⟨m, hm⟩ := h d hd' k
    exact ⟨d, m, fun h ↦ ha ((show d 0 = a from hd 0 Nat.zero_lt_one) ▸ h), hm⟩
  choose word len hnew hc using step
  let next (k : ℕ) (s : A) : A :=
    ⟨insert (word k s 0) (s.val ∪
      ⋃ p ∈ meetings U f k (word k s) (len k s), starts p.val),
      (s.property.union ((hc k s).biUnion fun p _ ↦ countable_starts p.val)).insert _⟩
  let used : ℕ → A := Nat.rec ⟨∅, countable_empty⟩ next
  have hmono : Monotone (fun k ↦ (used k).val) := monotone_nat_of_le_succ
    fun _ _ h ↦ Or.inr (Or.inl h)
  let d (i : ℕ) := word i (used i)
  let m (i : ℕ) := len i (used i)
  have hd : Injective (fun i ↦ d i 0) := by
    apply Injective.of_lt_imp_ne
    intro i j hij he
    have hi : d i 0 ∈ (used (i + 1)).val := Or.inl rfl
    exact hnew j (used j) (show d j 0 ∈ (used j).val by rw [← he]; exact hmono hij hi)
  let r : Row ι := {
    split := 0
    word := d
    len := fun i ↦ m i + 1
    common := fun _ _ h ↦ (Nat.not_lt_zero _ h).elim
    distinct := hd
    lt_len := fun _ ↦ Nat.zero_lt_succ _
  }
  obtain ⟨s, hs⟩ := touches r
  have hs0 : s.val.split = 0 := by
    by_contra hne
    obtain ⟨i, hi⟩ := r.avoids (s.val.word 0)
    obtain ⟨w, hw, j, -, hj⟩ := hs i 0
    exact disjoint_left.mp hi hw (cylinder_anti _ (show 1 ≤ s.val.split from
      Nat.one_le_iff_ne_zero.mpr hne) (Row.agrees hj))
  let p : fringe ι := ⟨added s, s, rfl, hs0⟩
  obtain ⟨j, hj⟩ := mem_nhds_iff.mp ((ho p).mem_nhds (hp p))
  obtain ⟨w, ⟨i, hi, hw⟩, hw'⟩ := hs (f p) j
  have hp' : p ∈ meetings U f i (d i) (m i) :=
    ⟨hi, w, cylinder_anti _ (Nat.le_succ _) (r.cell_subset i hw), hj hw'⟩
  obtain ⟨v, ⟨l, hl, hv⟩, t, -, ht⟩ := hs (i + 1) 0
  have he : d l 0 = s.val.word t 0 := by
    have hu : v 0 = d l 0 := Row.split_eq hv
    have ht' := Row.split_eq ht
    rw [hs0] at ht'
    exact hu.symm.trans ht'
  have hmem : d l 0 ∈ (used (i + 1)).val := Or.inr (Or.inr
    (mem_iUnion₂.mpr ⟨p, hp', t, he.symm⟩))
  exact hnew l (used l) (hmono hl hmem)

private def single (x : Space ι) := (fringe ι \ {x})ᶜ

private theorem open_single (x : Space ι) : IsOpen (single x) :=
  (closed_of_fringe sdiff_subset).isOpen_compl

private theorem mem_single (x : Space ι) : x ∈ single x :=
  fun h ↦ h.2 rfl

private theorem injective_on_fringe {U : fringe ι → Set (Space ι)}
    (hu : ∀ p, p.val ∈ U p) (hs : ∀ p, U p ⊆ single p.val) : Injective U := by
  intro a b he
  apply Subtype.ext
  by_contra hn
  exact hs b (show a.val ∈ U b by rw [← he]; exact hu a) ⟨a.property, hn⟩

/-- There is no locally countable open refinement of the cover isolating
each point of the closed discrete set of rows splitting at zero. -/
theorem not_paraLindelofSpace : ¬ ParaLindelofSpace (Space ι) := by
  intro h
  have hcov : ⋃₀ range (single (ι := ι)) = univ := eq_univ_of_forall fun x ↦
    mem_sUnion.mpr ⟨single x, mem_range_self x, mem_single x⟩
  obtain ⟨V, hv, hc⟩ := h.refineCover _ (forall_mem_range.mpr open_single) hcov
  choose U hU hp using fun p : fringe ι ↦ Refinements.member (hv 0).cover p.val
  have hs (p : fringe ι) : U p ⊆ single p.val := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := (hv 0).refines _ (hU p)
    have he : p.val = x := by
      by_contra hne
      exact hx (hp p) ⟨p.property, hne⟩
    rwa [he]
  obtain ⟨d, -, k, hk⟩ := expansion U (fun p ↦ (hv 0).isOpen _ (hU p)) hp
    (fun _ ↦ 0) dense_univ
  obtain ⟨W, hw, hcnt⟩ := hc (ordinary d)
  obtain ⟨m, hm⟩ := mem_nhds_iff.mp hw
  apply hk m
  apply (hcnt.preimage (injective_on_fringe hp hs)).mono
  rintro p ⟨-, e, he, he'⟩
  exact ⟨hU p, ordinary e, he', hm he⟩

/-- A σ-point-finite base would give an expansion locally finite one layer at a time
on a dense set of words. -/
theorem not_sigmaPointFiniteBase : ¬ HasSigmaPointFiniteBase (Space ι) := by
  classical
  rintro ⟨B, hb, hf⟩
  choose U hu hp hs using fun p : fringe ι ↦ hb.exists_subset_of_mem_open
    (mem_single p.val) (open_single p.val)
  choose f hmem using fun p ↦ mem_iUnion.mp (hu p)
  let V (k : ℕ) (p : fringe ι) := if f p ≤ k then ordinary ⁻¹' U p else ∅
  have hvo (k : ℕ) (p : fringe ι) : IsOpen (V k p) := by
    unfold V
    split
    · exact (hb.isOpen (hu p)).preimage denseEmbedding.1.continuous
    exact isOpen_empty
  have hvf (k : ℕ) (d : Word ι) : {p | d ∈ V k p}.Finite := by
    apply (((finite_Iic k).biUnion fun i _ ↦ hf i (ordinary d)).preimage
      (injective_on_fringe hp hs).injOn).subset
    intro p h
    by_cases hle : f p ≤ k
    · change d ∈ V k p at h
      simp only [V, ite_eq_left hle] at h
      exact mem_iUnion₂.mpr ⟨f p, hle, hmem p, h⟩
    simp [V, hle] at h
  have := baire_word ι
  choose G hg hd hfin using fun k ↦ dense_local_finite (V k) (hvo k) (hvf k)
  obtain ⟨d, hgd, k, hk⟩ := expansion U (fun p ↦ hb.isOpen (hu p)) hp f
    (dense_iInter_of_isOpen hg hd)
  obtain ⟨W, hw, hcnt⟩ := hfin k d (mem_iInter.mp hgd k)
  obtain ⟨m, hm⟩ := exists_cylinder hw
  apply hk m
  apply hcnt.countable.mono
  rintro p ⟨hle, e, he, he'⟩
  exact ⟨e, hm he, by simp only [V, ite_eq_left hle]; exact he'⟩

end TopologyByExample.LabelledCylinders
