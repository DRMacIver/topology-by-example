/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.QSetPowers
import all TopologyByExample.OpenProblems.Resolved.Interleaved
import TopologyByExample.OpenProblems.Resolved.NbhdSystem
import TopologyByExample.Theorems.TinyBundle071
import TopologyByExample.Theorems.SparseTwin059

/-!
# Ordinal fibres and discrete expansions

Place a tip and a copy of ω₁ at every index α. When α < β, isolated points
link the β-th tip to position β of the α-th copy, up to the first disagreement
of the binary codes for α and β. Countable compactness forces uniform bounds
along a whole fibre, but a closed discrete set only tests a bounded part of it.
The Q-set lemmas and interval colouring from the interleaved sequence
construction provide the separation thresholds on bounded parts.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3721

open QSetPowers

private abbrev Ω := OmegaOne

private abbrev Code := Ω → ℕ → Bool

private def Link (x : Code) (a b : Ω) (n : ℕ) : Prop :=
  a < b ∧ ∀ i < n, x a i = x b i

private inductive Pt (x : Code)
  | tip (b : Ω)
  | row (a t : Ω)
  | edge (a b : Ω) (n : ℕ)

open Pt

variable {x : Code} {a b c d t u : Ω} {m n : ℕ}

private def star (x : Code) (b : Ω) (k : ℕ) : Set (Pt x) := {z | match z with
  | tip c => c = b
  | row _ _ => False
  | edge c d n => d = b ∧ k ≤ n ∧ Link x c d n}

private def band (x : Code) (a : Ω) (s : Set Ω) (k : ℕ) : Set (Pt x) := {z | match z with
  | tip _ => False
  | row c t => c = a ∧ t ∈ s
  | edge c d n => c = a ∧ d ∈ s ∧ k ≤ n ∧ Link x c d n}

private theorem basis (t : Ω) : ∃ B : ℕ → Set Ω, (∀ i, t ∈ B i ∧ IsClopen (B i)) ∧
    (𝓝 t).HasAntitoneBasis B := by
  simpa only [id, and_comm] using (nhds_basis_isClopen t).exists_antitone_subbasis

private noncomputable def B (t : Ω) := (basis t).choose

private theorem base (t : Ω) (n : ℕ) : t ∈ B t n ∧ IsClopen (B t n) :=
  (basis t).choose_spec.1 n

private theorem refine_at {s : Set Ω} (hs : IsOpen s) (ht : t ∈ s) (k : ℕ) :
    ∃ j ≥ k, B t j ⊆ s := by
  obtain ⟨j, -, hj⟩ := (basis t).choose_spec.2.toHasBasis.mem_iff.mp (hs.mem_nhds ht)
  exact ⟨max j k, le_max_right _ _, ((basis t).choose_spec.2.antitone (le_max_left _ _)).trans hj⟩

private theorem sub_band {s v : Set Ω} (hs : s ⊆ v) (h : m ≤ n) :
    band x a s n ⊆ band x a v m := by
  rintro (_ | ⟨c, t⟩ | ⟨c, d, l⟩) hw
  · exact hw
  · exact ⟨hw.1, hs hw.2⟩
  exact ⟨hw.1, hs hw.2.1, h.trans hw.2.2.1, hw.2.2.2⟩

private noncomputable def sys (x : Code) : NbhdSystem (Pt x) where
  g k z := match z with
    | tip b => star x b k
    | row a t => band x a (B t k) k
    | edge a b n => {edge a b n}
  self k z := by
    cases z
    exacts [rfl, ⟨rfl, (base _ _).1⟩, rfl]
  anti z m n h := by
    cases z with
    | tip b =>
      rintro (_ | ⟨c, t⟩ | ⟨c, d, l⟩) hw
      · exact hw
      · exact hw
      exact ⟨hw.1, h.trans hw.2.1, hw.2.2⟩
    | row a t => exact sub_band ((basis t).choose_spec.2.antitone h) h
    | edge => exact Subset.rfl
  nbhd k z w hw := by
    cases w with
    | edge => exact ⟨0, singleton_subset_iff.mpr hw⟩
    | tip b =>
      cases z with
      | tip c => obtain rfl : b = c := hw; exact ⟨k, Subset.rfl⟩
      | row => exact False.elim hw
      | edge e i j => cases (show (tip b : Pt x) = edge e i j from hw)
    | row a t =>
      cases z with
      | tip => exact False.elim hw
      | row c u =>
        obtain ⟨rfl, ht⟩ : a = c ∧ t ∈ B u k := hw
        obtain ⟨j, hj, h⟩ := refine_at (base u k).2.isOpen ht k
        exact ⟨j, sub_band h hj⟩
      | edge e i j => cases (show (row a t : Pt x) = edge e i j from hw)

noncomputable local instance : TopologicalSpace (Pt x) := (sys x).topology
local instance : (sys x).Compatible := ⟨rfl⟩
local instance : FirstCountableTopology (Pt x) :=
  ⟨fun z ↦ ((sys x).hasBasis z).isCountablyGenerated⟩

private theorem open_band {s : Set Ω} (h : IsOpen s) : IsOpen (band x a s n) := by
  apply (sys x).isOpen_iff.mpr
  intro z hz
  cases z with
  | tip => exact False.elim hz
  | row c t =>
    obtain ⟨rfl, ht⟩ : c = a ∧ t ∈ s := hz
    obtain ⟨j, hj, h⟩ := refine_at h ht n
    exact ⟨j, sub_band h hj⟩
  | edge => exact ⟨0, singleton_subset_iff.mpr hz⟩

private theorem cont (a) : Continuous (row (x := x) a) := by
  apply continuous_def.mpr
  intro s hs
  refine isOpen_iff_forall_mem_open.mpr fun t ht ↦ ?_
  obtain ⟨n, hn⟩ := (sys x).isOpen_iff.mp hs _ ht
  exact ⟨B t n, fun u hu ↦ hn (show row a u ∈ (sys x).g n (row a t) from ⟨rfl, hu⟩),
    (base _ _).2.isOpen, (base _ _).1⟩

private theorem clash {s : Set Ω}
    (h : (star x b m ∩ band x a s n).Nonempty) :
    b ∈ s ∧ ∃ k, m ≤ k ∧ n ≤ k ∧ Link x a b k := by
  obtain ⟨z, hz, hw⟩ := h
  cases z with
  | tip => exact False.elim hw
  | row => exact False.elim hz
  | edge c d k =>
    obtain ⟨rfl, hm, hL⟩ : d = b ∧ m ≤ k ∧ Link x c d k := hz
    obtain ⟨rfl, hd, hn, -⟩ : c = a ∧ d ∈ s ∧ n ≤ k ∧ Link x c d k := hw
    exact ⟨hd, k, hm, hn, hL⟩

private theorem bands {s v : Set Ω}
    (h : (band x a s m ∩ band x b v n).Nonempty) :
    a = b ∧ (s ∩ v).Nonempty := by
  obtain ⟨z, hz, hw⟩ := h
  cases z with
  | tip => exact False.elim hz
  | row c t => exact ⟨hz.1.symm.trans hw.1, t, hz.2, hw.2⟩
  | edge c d k => exact ⟨hz.1.symm.trans hw.1, d, hz.2.1, hw.2.1⟩

private theorem stars (h : (star x a m ∩ star x b n).Nonempty) : a = b := by
  obtain ⟨z, hz, hw⟩ := h
  cases z with
  | tip c => exact Eq.trans (Eq.symm hz) hw
  | row => exact False.elim hz
  | edge => exact hz.1.symm.trans hw.1

private theorem restrict_link (hx : Injective x) (a b) :
    ∃ i, ∀ k ≥ i, ¬ Link x a b k := by
  by_cases h : a = b
  · exact ⟨0, fun _ _ h' ↦ h'.1.ne h⟩
  obtain ⟨j, hj⟩ := Function.ne_iff.mp (hx.ne h)
  exact ⟨j + 1, fun _ hk h' ↦ hj (h'.2 j hk)⟩

local instance : T1Space (Pt x) := by
  apply (sys x).t1Space
  intro z w h
  cases z with
  | edge => exact ⟨0, fun he ↦ h (Eq.symm he)⟩
  | tip b =>
    cases w with
    | row => exact ⟨0, id⟩
    | tip c => exact ⟨0, fun he ↦ h (congrArg tip (Eq.symm he))⟩
    | edge a c k => exact ⟨k + 1, fun he ↦ (Nat.lt_irrefl k) he.2.1⟩
  | row a t =>
    cases w with
    | tip => exact ⟨0, id⟩
    | edge b c k => exact ⟨k + 1, fun he ↦ (Nat.lt_irrefl k) he.2.2.1⟩
    | row c u =>
      by_cases he : t = u
      · exact ⟨0, fun h' ↦ h (congrArg₂ row h'.1.symm he)⟩
      obtain ⟨i, -, hi⟩ := refine_at isClosed_singleton.isOpen_compl he 0
      exact ⟨i, fun h' ↦ hi h'.2 rfl⟩

private theorem regular (hx : Injective x) : RegularSpace (Pt x) := by
  apply (sys x).regularSpace
  intro n z w h
  cases w with
  | edge => exact ⟨0, disjoint_singleton_left.mpr h⟩
  | tip b =>
    cases z with
    | edge a c l =>
      exact ⟨l + 1, disjoint_singleton_right.mpr fun he ↦ (Nat.lt_irrefl l) he.2.1⟩
    | tip c =>
      exact ⟨0, disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp fun he ↦
        h (stars he))⟩
    | row a t =>
      obtain ⟨i, hi⟩ := restrict_link hx a b
      refine ⟨i, disjoint_left.mpr fun y hy hy' ↦ ?_⟩
      obtain ⟨-, k, hk, -, hL⟩ := clash ⟨y, hy, hy'⟩
      exact hi k hk hL
  | row a t =>
    cases z with
    | edge b c l =>
      exact ⟨l + 1, disjoint_singleton_right.mpr fun he ↦ (Nat.lt_irrefl l) he.2.2.1⟩
    | tip b =>
      obtain ⟨i, hi⟩ := restrict_link hx a b
      refine ⟨i, disjoint_left.mpr fun y hy hy' ↦ ?_⟩
      obtain ⟨-, k, -, hk, hL⟩ := clash ⟨y, hy', hy⟩
      exact hi k hk hL
    | row c u =>
      by_cases he : a = c
      · have ht : t ∉ B u n := fun ht ↦ h ⟨he, ht⟩
        obtain ⟨i, -, hi⟩ := refine_at (base u n).2.isClosed.isOpen_compl ht 0
        refine ⟨i, disjoint_left.mpr fun y hy hy' ↦ ?_⟩
        obtain ⟨-, r, hr, hr'⟩ := bands ⟨y, hy, hy'⟩
        exact hi hr hr'
      exact ⟨0, disjoint_left.mpr fun y hy hy' ↦ he (bands ⟨y, hy, hy'⟩).1⟩

private def Colours (x : Code) :=
  ∀ j : Ω → ℕ, ∃ k : Ω → ℕ, ∀ a b n, k a ≤ n → k b ≤ n → Link x a b n → j a = j b

private theorem colours (hma : SetTheory.MartinsAxiomSigmaCentredFull)
    (hch : ¬ Cardinal.continuum.{0} = Cardinal.aleph 1) (hx : Injective x) : Colours x := by
  classical
  intro j
  choose R hR using fun i : ℕ ↦ exists_separating hma hch hx mk_omegaOne 1
    (S := fun f ↦ j (f 0) = i) (fun _ _ h ↦ congrArg (fun a ↦ j a = i) (h 0 Nat.one_pos))
  let k (a : Ω) := (Finset.range (j a + 1)).sup fun i ↦ R i fun _ ↦ a
  have hk (a i) (hi : i ≤ j a) : R i (fun _ ↦ a) ≤ k a :=
    Finset.le_sup (f := fun t ↦ R t fun _ ↦ a) (Finset.mem_range.mpr (Nat.succ_le_succ hi))
  refine ⟨k, fun a b n ha hb h ↦ ?_⟩
  rcases lt_trichotomy (j a) (j b) with he | he | he
  · exact (hR (j a) (fun _ ↦ a) (fun _ ↦ b) rfl he.ne' fun _ _ i hi ↦
      h.2 i (hi.trans_le (max_le ((hk a _ le_rfl).trans ha) ((hk b _ he.le).trans hb)))).elim
  · exact he
  exact (hR (j b) (fun _ ↦ b) (fun _ ↦ a) rfl he.ne' fun _ _ i hi ↦
    (h.2 i (hi.trans_le (max_le ((hk b _ le_rfl).trans hb) ((hk a _ he.le).trans ha)))).symm).elim

private theorem bounded_links (h : Colours x) (f : Ω → Ω) :
    ∃ k : Ω → ℕ, ∀ a b n, k a ≤ n → k b ≤ n → Link x a b n → f a < b := by
  choose g hg using fun a ↦ exists_gt (max (f a) a)
  obtain ⟨j, hj⟩ := Interleaved.exists_colouring (A := id) (B := fun a ↦ Order.succ (g a))
    (H := univ) (fun a ↦ (OmegaOne.countable_Iio a).mono fun _ h ↦ h.2)
  obtain ⟨k, hk⟩ := h j
  refine ⟨k, fun a b n ha hb hL ↦ ?_⟩
  by_contra! hh
  apply hL.1.ne
  apply hj (Order.succ b) _ _ (hk a b n ha hb hL)
  · exact ⟨trivial, hL.1.trans (Order.lt_succ _),
      Order.succ_lt_succ (hh.trans_lt (max_lt_iff.mp (hg a)).1)⟩
  exact ⟨trivial, Order.lt_succ _, Order.succ_lt_succ (max_lt_iff.mp (hg b)).2⟩

private theorem row_finite {D : Set (Pt x)} (hD : IsClosed D) (hd : IsDiscrete D) (a) :
    (row a ⁻¹' D).Finite := by
  by_contra hinf
  obtain ⟨t, -, ht⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ _) hinf
  have h := FirstCountableCwh.isClosed_of_subset_of_isDiscrete hD hd
    (show D \ {row a t} ⊆ D from sdiff_subset)
  have he : row a ⁻¹' (D \ {row a t}) = row a ⁻¹' D \ {t} := by
    ext
    simp
  have hs := h.preimage (cont a)
  rw [he] at hs
  exact (hs.closure_subset (mem_closure_iff_clusterPt.mpr
    (accPt_principal_iff_clusterPt.mp ht))).2 rfl

private noncomputable def window (D : Set (Pt x)) (a t : Ω) :=
  Iic t \ ⋃ s ∈ (row a ⁻¹' D ∩ Iio t), Iic s

private theorem window_self (D : Set (Pt x)) (a t) : t ∈ window D a t := by
  refine ⟨mem_Iic.mpr le_rfl, fun h ↦ ?_⟩
  obtain ⟨s, hs, hst⟩ := mem_iUnion₂.mp h
  exact (show s < t from hs.2).not_ge hst

private theorem windows {D : Set (Pt x)} (ht : row a t ∈ D) (hu : row a u ∈ D)
    (h : (window D a t ∩ window D a u).Nonempty) : t = u := by
  obtain ⟨v, hv, hv'⟩ := h
  rcases lt_trichotomy t u with hl | he | hl
  · exact (hv'.2 (mem_biUnion (show t ∈ row a ⁻¹' D ∩ Iio u from ⟨ht, hl⟩) hv.1)).elim
  · exact he
  exact (hv.2 (mem_biUnion (show u ∈ row a ⁻¹' D ∩ Iio t from ⟨hu, hl⟩) hv'.1)).elim

private noncomputable def region (D : Set (Pt x)) (k : Ω → ℕ) : Pt x → Set (Pt x)
  | tip b => star x b (k b)
  | row a t => band x a (window D a t) (k a)
  | edge a b n => {edge a b n}

private theorem cwh (h : Colours x) : IsCollectionwiseHausdorff (Pt x) := by
  intro D hD hd
  choose b hb using fun a ↦ (row_finite hD hd a).bddAbove
  obtain ⟨k, hk⟩ := bounded_links h b
  let U (z : D) := region D k z.val \ (D \ {z.val})
  refine ⟨U, fun z ↦ ⟨IsOpen.sdiff ?_
    (FirstCountableCwh.isClosed_of_subset_of_isDiscrete hD hd sdiff_subset),
    ⟨?_, fun h ↦ h.2 rfl⟩⟩, ?_⟩
  · rcases z with ⟨(i | ⟨a, t⟩ | ⟨a, d, n⟩), hz⟩
    · exact (sys x).isOpen (k i) (tip i)
    · apply open_band
      exact SuccOrder.isOpen_Iic.sdiff
        (((row_finite hD hd a).inter_of_left _).isClosed_biUnion fun _ _ ↦ isClosed_Iic)
    · exact (sys x).isOpen 0 (edge a d n)
  · rcases z with ⟨(_ | ⟨a, t⟩ | ⟨a, d, n⟩), hz⟩
    exacts [rfl, ⟨rfl, window_self D a t⟩, rfl]
  intro z w hne
  refine disjoint_left.mpr fun y hy hw ↦ ?_
  have hzy : y ≠ z.val := fun he ↦ hw.2 ⟨he.symm ▸ z.property, fun h' ↦
    hne (Subtype.ext (he.symm.trans h'))⟩
  have hwy : y ≠ w.val := fun he ↦ hy.2 ⟨he.symm ▸ w.property, fun h' ↦
    hne (Subtype.ext (Eq.trans (Eq.symm h') he))⟩
  have hbad {a t d} (hr : row a t ∈ D)
      (hs : y ∈ star x d (k d)) (hr' : y ∈ band x a (window D a t) (k a)) : False := by
    obtain ⟨hdt, n, hn, hn', hL⟩ := clash ⟨y, hs, hr'⟩
    exact (hk _ _ _ hn' hn hL).not_ge (le_trans hdt.1 (hb a hr))
  rcases z with ⟨z, hz⟩
  rcases w with ⟨w, hw'⟩
  cases z with
  | edge => exact hzy hy.1
  | tip a =>
    cases w with
    | edge => exact hwy hw.1
    | tip b => exact hne (Subtype.ext (congrArg tip (stars ⟨y, hy.1, hw.1⟩)))
    | row => exact hbad hw' hy.1 hw.1
  | row a t =>
    cases w with
    | edge => exact hwy hw.1
    | tip => exact hbad hz hw.1 hy.1
    | row d u =>
      obtain ⟨rfl, he⟩ := bands ⟨y, hy.1, hw.1⟩
      exact hne (Subtype.ext (congrArg (row a) (windows hz hw' he)))

private def block (x : Code) (a : Ω) (k : ℕ) := star x a k ∪ band x a univ k

private theorem open_block : IsOpen (block x a n) :=
  ((sys x).isOpen n (tip a)).union (open_band isOpen_univ)

private theorem block_inter {j k : Ω → ℕ}
    (hk : ∀ a b n, k a ≤ n → k b ≤ n → Link x a b n → j a = j b)
    (hm : k a ≤ m) (hn : k b ≤ n) {z : Pt x}
    (ha : z ∈ block x a m) (hb : z ∈ block x b n) : j a = j b := by
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact congrArg j (stars ⟨z, ha, hb⟩)
  · obtain ⟨-, l, h1, h2, hL⟩ := clash ⟨z, ha, hb⟩
    exact (hk _ _ _ (hn.trans h2) (hm.trans h1) hL).symm
  · obtain ⟨-, l, h1, h2, hL⟩ := clash ⟨z, hb, ha⟩
    exact hk _ _ _ (hm.trans h2) (hn.trans h1) hL
  exact congrArg j (bands ⟨z, ha, hb⟩).1

private theorem whole (V : ℕ → Set Ω) (ho : ∀ i, IsOpen (V i)) (hm : Monotone V)
    (hc : ∀ t, ∃ i, t ∈ V i) : ∃ i, ∀ t, t ∈ V i := by
  obtain ⟨i, hi⟩ := CountablyCompactSpace.isCountablyCompact_univ.elim_directed_cover V ho
    (fun t _ ↦ mem_iUnion.mpr (hc t)) hm.directed_le
  exact ⟨i, fun t ↦ hi (mem_univ t)⟩

private theorem cp (h : Colours x) : CountablyParacompactSpace (Pt x) := by
  apply countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mpr
  intro F hc hf he
  have misses (z : Pt x) : ∃ i, z ∉ F i := by
    by_contra! h
    exact notMem_empty z (he ▸ mem_iInter.mpr h)
  have step (a : Ω) : ∃ i, tip a ∉ F i ∧ ∀ t, row a t ∉ F i := by
    obtain ⟨i, hi⟩ := misses (tip a)
    obtain ⟨j, hj⟩ := whole (fun n ↦ row a ⁻¹' (F n)ᶜ)
      (fun n ↦ (hc n).isOpen_compl.preimage (cont a))
      (fun _ _ h ↦ preimage_mono (compl_subset_compl.mpr (hf h)))
      (fun t ↦ misses (row a t))
    exact ⟨max i j, fun h ↦ hi (hf (le_max_left _ _) h),
      fun t h ↦ hj t (hf (le_max_right _ _) h)⟩
  choose j ht hr using step
  obtain ⟨k, hk⟩ := h j
  let G (n) := F n ∪ ⋃ a ∈ {a | n < j a}, block x a (max n (k a))
  have op (n) : IsOpen (G n) := by
    apply isOpen_iff_forall_mem_open.mpr
    have ha (a) (h : n < j a) : block x a (max n (k a)) ⊆ G n :=
      fun _ hz ↦ Or.inr (mem_iUnion₂.mpr ⟨a, h, hz⟩)
    rintro z (hz | hz)
    · cases z with
      | edge a b i => exact ⟨_, singleton_subset_iff.mpr (Or.inl hz),
          (sys x).isOpen 0 (edge a b i), rfl⟩
      | tip a => exact ⟨_, ha a (lt_of_not_ge fun h ↦ ht a (hf h hz)), open_block, Or.inl rfl⟩
      | row a t => exact ⟨_, ha a (lt_of_not_ge fun h ↦ hr a t (hf h hz)), open_block,
          Or.inr ⟨rfl, trivial⟩⟩
    obtain ⟨a, h, hz'⟩ := mem_iUnion₂.mp hz
    exact ⟨_, ha a h, open_block, hz'⟩
  refine ⟨G, op, fun _ ↦ subset_union_left, eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_⟩
  obtain ⟨i, hi⟩ := misses z
  have aux (a : Ω) (ha : z ∈ block x a (k a)) : False := by
    let n := max i (j a)
    have hn : z ∉ F n := fun h ↦ hi (hf (le_max_left _ _) h)
    obtain ⟨y, ⟨hy, hyf⟩, hy'⟩ := mem_closure_iff.mp (mem_iInter.mp hz n) _
      (open_block.inter (hc n).isOpen_compl) ⟨ha, hn⟩
    obtain ⟨b, h, hyb⟩ := mem_iUnion₂.mp (hy'.resolve_left hyf)
    exact (show n < j b from h).not_ge
      ((block_inter hk le_rfl (le_max_right _ _) hy hyb).symm.le.trans
      (le_max_right _ _))
  cases z with
  | tip a => exact aux a (Or.inl rfl)
  | row a t => exact aux a (Or.inr ⟨rfl, trivial⟩)
  | edge a b m =>
    let n := max i (m + 1)
    have hn : edge a b m ∉ F n := fun h ↦ hi (hf (le_max_left _ _) h)
    obtain ⟨y, rfl, hy⟩ := mem_closure_iff.mp (mem_iInter.mp hz n) _
      ((sys x).isOpen 0 (edge a b m)) (by rfl)
    obtain ⟨c, -, hh⟩ := mem_iUnion₂.mp (hy.resolve_left hn)
    have hnm : ¬ max n (k c) ≤ m := by omega
    exact hh.elim (fun h ↦ hnm h.2.1) (fun h ↦ hnm h.2.2.1)

private theorem tips_closed : IsClosed (range (tip (x := x))) := by
  apply isOpen_compl_iff.mp
  apply (sys x).isOpen_iff.mpr
  intro z hz
  cases z with
  | tip b => exact (hz (mem_range_self b)).elim
  | row a t => exact ⟨0, by rintro _ h ⟨i, rfl⟩; exact h⟩
  | edge a b i =>
    exact ⟨0, by rintro _ h ⟨j, rfl⟩; cases (show (tip j : Pt x) = edge a b i from h)⟩

private theorem tips_discrete : IsDiscrete (range (tip (x := x))) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨a, rfl⟩
  refine ⟨_, (sys x).isOpen 0 (tip a), eq_singleton_iff_unique_mem.mpr
    ⟨⟨rfl, mem_range_self a⟩, ?_⟩⟩
  rintro _ ⟨h, b, rfl⟩
  exact congrArg tip h

private theorem pair_close (x : Code) (k : Ω → ℕ) :
    ∃ a b n, k a ≤ n ∧ k b ≤ n ∧ Link x a b n := by
  let f (a : Ω) := (k a, List.ofFn fun i : Fin (k a) ↦ x a i)
  have h : ¬ Injective f := fun hi ↦
    not_countable hi.countable
  obtain ⟨a, b, h1, h2⟩ := Function.not_injective_iff.mp h
  have hk : k a = k b := congrArg Prod.fst h1
  have he (i) (hi : i < k a) : x a i = x b i := by
    have h3 := congrArg (fun p : ℕ × List Bool ↦ p.2[i]?) h1
    simpa [f, hi, hi.trans_eq hk] using h3
  rcases h2.lt_or_gt with h' | h'
  · exact ⟨a, b, k a, le_rfl, hk.ge, h', he⟩
  exact ⟨b, a, k a, hk.ge, le_rfl, h', fun i hi ↦ (he i hi).symm⟩

private theorem not_strong (hx : Injective x) (U : Ω → Set (Pt x))
    (hu : ∀ a, IsOpen (U a) ∧ tip a ∈ U a) (hd : IsDiscreteFamily U) : False := by
  classical
  choose k hk using fun a ↦ (sys x).isOpen_iff.mp (hu a).1 _ (hu a).2
  let E (a n) := {t | ∃ s : Set Ω, IsOpen s ∧ t ∈ s ∧
    ∀ b, Disjoint (band x a s n) (star x b (k b))}
  have ho (a n) : IsOpen (E a n) := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro t ⟨s, hs, ht, he⟩
    exact ⟨s, fun u h ↦ ⟨s, hs, h, he⟩, hs, ht⟩
  have hm (a) : Monotone (E a) := by
    rintro n m h t ⟨s, hs, ht, he⟩
    exact ⟨s, hs, ht, fun b ↦ (he b).mono_left (sub_band Subset.rfl h)⟩
  have hc (a t) : ∃ n, t ∈ E a n := by
    obtain ⟨W, hw, ht, hh⟩ := hd (row a t)
    obtain ⟨j, hj⟩ := (sys x).isOpen_iff.mp hw _ ht
    by_cases h : ∃ b, (W ∩ U b).Nonempty
    · obtain ⟨b, hb⟩ := h
      obtain ⟨i, hi⟩ := restrict_link hx a b
      refine ⟨max j i, B t j, (base t j).2.isOpen, (base t j).1, fun c ↦
        disjoint_left.mpr fun y hy hy' ↦ ?_⟩
      have he := hh b c hb ⟨y, hj (sub_band Subset.rfl (le_max_left j i) hy), hk c hy'⟩
      subst c
      obtain ⟨-, n, -, hn, hL⟩ := clash ⟨y, hy', hy⟩
      exact hi n ((le_max_right _ _).trans hn) hL
    exact ⟨j, B t j, (base t j).2.isOpen, (base t j).1, fun b ↦ disjoint_left.mpr
      fun y hy hy' ↦ h ⟨b, y, hj hy, hk b hy'⟩⟩
  choose l hl using fun a ↦ whole (E a) (ho a) (hm a) (hc a)
  obtain ⟨a, b, n, ha, hb, hL⟩ := pair_close x (fun a ↦ max (k a) (l a))
  obtain ⟨s, _, hbs, hs⟩ := hl a b
  exact (disjoint_left.mp (hs b)) (a := edge a b n) ⟨rfl, hbs, (max_le_iff.mp ha).2, hL⟩
    ⟨rfl, (max_le_iff.mp hb).1, hL⟩

/-- In Model 7a there is a regular first countable countably paracompact
collectionwise Hausdorff space with no discrete expansion of its tips. -/
public theorem disproved (h : SuslinLine.ExistsBinarySouslinTree ∧
    SetTheory.MartinsAxiomSigmaCentredFull ∧ ¬ Cardinal.continuum.{0} = Cardinal.aleph 1 ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ PearlTopologyProceedings1.PearlD43FirstCountableCpCwhIsStronglyCwh := by
  obtain ⟨x, hx⟩ := exists_points
  have hc := colours h.2.1 h.2.2.1 hx
  intro hs
  obtain ⟨U, hu, hd⟩ := hs (Pt x) (regular hx) inferInstance inferInstance (cp hc) (cwh hc)
    _ tips_closed tips_discrete
  let e (a : Ω) : range (tip (x := x)) := ⟨tip a, mem_range_self a⟩
  refine not_strong hx (U ∘ e) (fun a ↦ hu (e a)) fun z ↦ ?_
  obtain ⟨W, hw, hz, hh⟩ := hd z
  exact ⟨W, hw, hz, fun a b ha hb ↦ tip.inj (congrArg Subtype.val (hh (e a) (e b) ha hb))⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp3721
