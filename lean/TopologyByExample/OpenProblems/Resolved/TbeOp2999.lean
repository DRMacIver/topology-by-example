/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.Cohen.Power
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.CohenSymmetry.Copy
import TopologyByExample.Forcing.Cohen.Support
import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.Principles.Coding
import all TopologyByExample.OpenProblems.Resolved.ArchimedeanUltrapower

/-!
# Small natural-number ultrapowers in the Cohen model

Jin and Shelah, *Possible size of an ultrapower of ω*, Theorem 2.8,
use Cohen forcing over a measurable cardinal for a different ultrapower
property. Here we use finite assignments to the coordinates of names,
with labels given by successively finer restrictions of the coordinates.

Add κ Cohen reals to a model with a supercompact κ. In the extension, take
the ground fine measure on X = Pκ(κ) as a filter base. Choose one representative
of each nonconstant class of ground functions X → κ × ω modulo this measure.
Each representative gives a bit function on X by evaluating the generic at
the indicated coordinate. Every finite bit pattern occurs on each member
of the base. Moreover, each function X → ℕ is continuous in countably many
such bits on a member of the base. This follows by thinning the nice names
to a common table of finite decisions.

Restrict the representatives to successively longer initial segments of a
ground enumeration of X. There are at most κ possible restrictions at each
stage, and each countable support used above is separated at some stage.
Color each function by this stage, the restrictions of its supporting
representatives, and its table of finite decisions. To make a finite family
of pairs of equally colored functions agree, process the pairs in increasing
order of stage. At each step synchronize the decisions using equal labels.
A coherent finite assignment stays coherent as the labels become finer.
Thus all these agreements extend the base to a uniform ultrafilter with
at most κ = 𝔠 natural-number classes. Diagonalization gives more than 𝔠
real classes.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Cardinal Filter Function
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2999

open EventuallyDifferent BetaNatAndUltrafilters

variable {X D L T : Type} [LinearOrder L]

private structure Panel (X D L T : Type) [LinearOrder L] where
  base : Filter X
  size : #X = 𝔠
  full : ∀ A : Set X, #A < #X → Aᶜ ∈ base
  levels : #L ≤ 𝔠
  labels : #T ≤ 𝔠
  tag : L → D → T
  finer : ∀ i j, i ≤ j → ∀ d e, tag j d = tag j e → tag i d = tag i e
  bit : D → X → Bool
  free : ∀ A ∈ base, ∀ s : Finset D, ∀ a : D → Bool, ∃ x ∈ A, ∀ d ∈ s, bit d x = a d
  read : ∀ f : X → ℕ, ∃ i : L, ∃ u : ℕ → D, ∃ A ∈ base,
    (∀ n m, tag i (u n) = tag i (u m) → u n = u m) ∧
    ∀ x ∈ A, ∃ k : ℕ, ∀ y ∈ A, (∀ n < k, bit (u n) y = bit (u n) x) → f y = f x

namespace Panel

variable (P : Panel X D L T)

private structure Rule (f : X → ℕ) where
  i : L
  u : ℕ → D
  A : Set X
  large : A ∈ P.base
  sep : ∀ n m, P.tag i (u n) = P.tag i (u m) → u n = u m
  loc : ∀ x ∈ A, ∃ k : ℕ, ∀ y ∈ A,
    (∀ n < k, P.bit (u n) y = P.bit (u n) x) → f y = f x

private abbrev Color (L T : Type) := L × (ℕ → T) × Set ((Σ k : ℕ, Fin k → Bool) × ℕ)

private noncomputable def Rule.color {P : Panel X D L T} {f : X → ℕ} (r : P.Rule f) :
    Color L T :=
  (r.i, P.tag r.i ∘ r.u, {p | ∀ x ∈ r.A,
    (∀ j : Fin p.1.1, P.bit (r.u j) x = p.1.2 j) → f x = p.2})

include P in
private theorem card_color : #(Color L T) ≤ 𝔠 := by
  have ha : #(ℕ → T) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_nat]
    exact (power_le_power_right P.labels).trans continuum_power_aleph0.le
  have hb : #(Set ((Σ k : ℕ, Fin k → Bool) × ℕ)) ≤ 𝔠 := by
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left (by norm_num) mk_le_aleph0
  unfold Color
  rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id]
  exact (mul_le_mul' P.levels ((mul_le_mul' ha hb).trans continuum_mul_self.le)).trans
    continuum_mul_self.le

private def Coherent (i : L) (s : Finset D) (a : D → Bool) :=
  ∀ d ∈ s, ∀ e ∈ s, P.tag i d = P.tag i e → a d = a e

-- Extend a coherent assignment on s by copying a deciding pattern to both supports.
private theorem extend {f g : X → ℕ} (r : P.Rule f) (r' : P.Rule g)
    (he : r.color = r'.color) (s : Finset D) (a : D → Bool) (ha : P.Coherent r.i s a) :
    ∃ (t : Finset D) (b : D → Bool), s ⊆ t ∧ (∀ d ∈ s, b d = a d) ∧
      P.Coherent r.i t b ∧ ∀ x ∈ r.A ∩ r'.A, (∀ d ∈ t, P.bit d x = b d) → f x = g x := by
  classical
  have he1 : r.i = r'.i := congrArg Prod.fst he
  have he2 (n : ℕ) : P.tag r.i (r.u n) = P.tag r.i (r'.u n) := by
    have h : P.tag r.i (r.u n) = P.tag r'.i (r'.u n) :=
      congrFun (congrArg (fun c ↦ c.2.1) he) n
    exact h.trans (by rw [he1])
  let I := s.image (P.tag r.i)
  let c (i : T) : Bool := decide (∃ d ∈ s, P.tag r.i d = i ∧ a d = true)
  have hc (d : D) (hd : d ∈ s) : c (P.tag r.i d) = a d := by
    unfold c
    by_cases h : a d = true
    · simp [h, show ∃ e ∈ s, P.tag r.i e = P.tag r.i d ∧ a e = true from ⟨_, hd, rfl, h⟩]
    · have hn : ¬ ∃ e ∈ s, P.tag r.i e = P.tag r.i d ∧ a e = true := by
        rintro ⟨e, he, hh, ht⟩
        exact h ((ha e he d hd hh).symm.trans ht)
      simp [hn, Bool.eq_false_iff.mpr h]
  let W := range r.u ∩ (P.tag r.i ⁻¹' (I : Set T))
  have hw : W.Finite := by
    refine Finite.of_finite_image (f := P.tag r.i)
      (I.finite_toSet.subset (by rintro _ ⟨d, h, rfl⟩; exact h.2)) ?_
    rintro _ ⟨⟨n, rfl⟩, _⟩ _ ⟨⟨m, rfl⟩, _⟩ e
    exact r.sep n m e
  obtain ⟨x, hx, hb⟩ := P.free _ r.large hw.toFinset (c ∘ P.tag r.i)
  obtain ⟨k, hk⟩ := r.loc x hx
  let v : Fin k → Bool := fun j ↦ P.bit (r.u j) x
  have hmem : (⟨k, v⟩, f x) ∈ r.color.2.2 :=
    fun y hy h ↦ hk y hy fun n hn ↦ h ⟨n, hn⟩
  rw [he] at hmem
  let w (i : T) : Bool := decide (∃ n, P.tag r.i (r.u n) = i ∧ P.bit (r.u n) x = true)
  let b (d : D) := if P.tag r.i d ∈ I then c (P.tag r.i d) else w (P.tag r.i d)
  have hb' (n : ℕ) : b (r.u n) = P.bit (r.u n) x := by
    unfold b
    split
    · next h => exact (hb _ (hw.mem_toFinset.mpr ⟨mem_range_self n, h⟩)).symm
    · unfold w
      rw [Bool.eq_iff_iff, decide_eq_true_eq]
      exact ⟨fun ⟨m, hm, h⟩ ↦ r.sep m n hm ▸ h, fun h ↦ ⟨n, rfl, h⟩⟩
  let t := s ∪ ((Finset.range k).image r.u ∪ (Finset.range k).image r'.u)
  refine ⟨t, b, Finset.subset_union_left, fun d hd ↦ ?_, ?_, ?_⟩
  · exact (ite_eq_left (Finset.mem_image_of_mem (P.tag r.i) hd)).trans (hc d hd)
  · intro d _ e _ eq
    unfold b
    rw [eq]
  · intro y hy h
    refine (hk y hy.1 fun n hn ↦ ?_).trans (hmem y hy.2 fun j ↦ ?_).symm
    · exact (h _ (Finset.mem_union.mpr (.inr (Finset.mem_union.mpr (.inl
        (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hn))))))).trans (hb' n)
    · have eq : b (r'.u j) = b (r.u j) := by unfold b; rw [he2]
      exact (h _ (Finset.mem_union.mpr (.inr (Finset.mem_union.mpr (.inr
        (Finset.mem_image_of_mem _ (Finset.mem_range.mpr j.isLt))))))).trans (eq.trans (hb' j))

private structure Goal (P : Panel X D L T) where
  f : X → ℕ
  g : X → ℕ
  r : P.Rule f
  r' : P.Rule g
  he : r.color = r'.color

private theorem simultaneous (H : Finset P.Goal) :
    ∃ (s : Finset D) (a : D → Bool) (A : Set X), A ∈ P.base ∧
      (∀ i, (∀ h ∈ H, h.r.i ≤ i) → P.Coherent i s a) ∧
      ∀ x ∈ A, (∀ d ∈ s, P.bit d x = a d) → ∀ h ∈ H, h.f x = h.g x := by
  classical
  induction H using Finset.strongInductionOn
  · rename_i H ih
    rcases H.eq_empty_or_nonempty with rfl | hn
    · exact ⟨∅, fun _ ↦ false, univ, univ_mem, by simp [Coherent]⟩
    obtain ⟨h, hh, hm⟩ := H.exists_max_image (fun h ↦ h.r.i) hn
    obtain ⟨s, a, A, ha, hc, hs⟩ := ih (H.erase h) (Finset.erase_ssubset hh)
    obtain ⟨t, b, hst, he, hc', ht⟩ := P.extend h.r h.r' h.he s a
      (hc h.r.i fun k hk ↦ hm k (Finset.mem_of_mem_erase hk))
    refine ⟨t, b, _, inter_mem ha (inter_mem h.r.large h.r'.large), ?_, ?_⟩
    · intro i hi d hd e he eq
      exact hc' d hd e he (P.finer _ _ (hi h hh) d e eq)
    · intro x hx hb k hk
      by_cases hke : k = h
      · subst k
        exact ht x hx.2 hb
      exact hs x hx.1 (fun d hd ↦ (hb d (hst hd)).trans (he d hd)) k
        (Finset.mem_erase.mpr ⟨hke, hk⟩)

include P in
private theorem small :
    ∃ p : Ultrafilter X, (∀ A ∈ p, #A = #X) ∧ ∀ (I : Type) (f : I → X → ℕ),
      (∀ i j, (∀ᶠ x in (p : Filter X), f i x = f j x) → i = j) → #I ≤ 𝔠 := by
  classical
  let E : Filter X :=
    { sets := {A | ∃ H : Finset P.Goal, ∃ B ∈ P.base,
        ∀ x ∈ B, (∀ h ∈ H, h.f x = h.g x) → x ∈ A}
      univ_sets := ⟨∅, univ, univ_mem, fun _ _ _ ↦ trivial⟩
      sets_of_superset := by
        rintro A C ⟨H, B, hb, hs⟩ h
        exact ⟨H, B, hb, fun _ hx he ↦ h (hs _ hx he)⟩
      inter_sets := by
        rintro A C ⟨H, B, hb, hs⟩ ⟨K, D, hd, ht⟩
        exact ⟨H ∪ K, _, inter_mem hb hd, fun x hx he ↦
          ⟨hs x hx.1 (fun h hh ↦ he h (Finset.mem_union.mpr (.inl hh))),
           ht x hx.2 (fun k hk ↦ he k (Finset.mem_union.mpr (.inr hk)))⟩⟩ }
  have : E.NeBot := by
    rw [neBot_iff, ne_eq, ← empty_mem_iff_bot]
    rintro ⟨H, B, hb, he⟩
    obtain ⟨s, a, A, ha, _, hs⟩ := P.simultaneous H
    obtain ⟨x, hx, hh⟩ := P.free _ (inter_mem ha hb) s a
    exact he x hx.2 (hs x hx.1 hh)
  refine ⟨Ultrafilter.of E, fun A ha ↦ le_antisymm (mk_set_le _) (not_lt.mp fun h ↦ ?_), ?_⟩
  · have hc : Aᶜ ∈ E := ⟨∅, _, P.full A h, fun _ hx _ ↦ hx⟩
    exact Ultrafilter.compl_mem_iff_notMem.mp (Ultrafilter.of_le E hc) ha
  intro I f h
  have hr (i : I) : Nonempty (P.Rule (f i)) := by
    obtain ⟨j, u, A, ha, hs, hl⟩ := P.read (f i)
    exact ⟨j, u, A, ha, hs, hl⟩
  let r (i : I) := Classical.choice (hr i)
  refine le_trans (mk_le_of_injective (f := fun i ↦ (r i).color) ?_) P.card_color
  intro i j e
  let g : P.Goal := ⟨_, _, r i, r j, e⟩
  have he : {x | f i x = f j x} ∈ E :=
    ⟨{g}, univ, univ_mem, fun _ _ hx ↦ hx g (Finset.mem_singleton_self _)⟩
  exact h i j (Ultrafilter.of_le E he)

end Panel

section Cardinality

variable (p : Ultrafilter X) (hx : #X = 𝔠) (hu : ∀ A : Set X, A ∈ p → #A = #X)

include hx hu in
private theorem unbounded : ∃ g : X → ℕ, ∀ n, ∀ᶠ x in (p : Filter X), n < g x := by
  classical
  obtain ⟨e⟩ : Nonempty (X ≃ Set ℕ) := Cardinal.eq.mp (hx.trans mk_set_nat.symm)
  let S : Set ℕ := {n | {x | n ∈ e x} ∈ p}
  have ht (n : ℕ) : ∀ᶠ x in (p : Filter X), n ∈ e x ↔ n ∈ S := by
    by_cases h : n ∈ S
    · exact (show ∀ᶠ x in (p : Filter X), n ∈ e x from h).mono fun _ hm ↦ iff_of_true hm h
    · exact (show ∀ᶠ x in (p : Filter X), n ∉ e x from
        Ultrafilter.compl_mem_iff_notMem.mpr h).mono fun _ hm ↦ iff_of_false hm h
  have hn : ∀ᶠ x in (p : Filter X), e x ≠ S := by
    change {x | e x = S}ᶜ ∈ p
    apply Ultrafilter.compl_mem_iff_notMem.mpr
    intro h
    have hsub : {x | e x = S}.Subsingleton := fun _ ha _ hb ↦
      e.injective ((show e _ = S from ha).trans hb.symm)
    exact aleph0_lt_continuum.not_ge ((hx ▸ hu _ h ▸ mk_le_aleph0_iff.mpr hsub.countable))
  have hd (x : X) (h : e x ≠ S) : ∃ n, ¬ (n ∈ e x ↔ n ∈ S) :=
    not_forall.mp (fun eq ↦ h (Set.ext eq))
  refine ⟨fun x ↦ if h : e x ≠ S then Nat.find (hd x h) else 0, fun n ↦ ?_⟩
  have h := (eventually_all_finite (finite_Iic n)).mpr (fun i _ ↦ ht i)
  filter_upwards [h, hn] with x hx hne
  rw [dite_eq_left hne]
  exact not_le.mp fun hl ↦ Nat.find_spec (hd x hne) (hx _ hl)

include hx hu in
private theorem lower : 𝔠 ≤ #(range (ar p)) := by
  classical
  obtain ⟨g, hg⟩ := unbounded p hx hu
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (Finset ℕ)
  let c (A : Set ℕ) (x : X) := e ((Finset.range (g x)).filter (· ∈ A))
  have h (A B : Set ℕ) (heq : ∀ᶠ x in (p : Filter X), c A x = c B x) :
      A = B := by
    ext n
    obtain ⟨x, hx, hn⟩ := (heq.and (hg n)).exists
    have hm := congrArg (fun s : Finset ℕ ↦ n ∈ s) (he hx)
    simpa [hn] using hm
  have hb := mk_le_archimedean p c h
  rw [mk_set, mk_nat] at hb
  by_contra! hlt
  exact (add_lt_of_lt aleph0_lt_continuum.le aleph0_lt_continuum hlt).not_ge hb

private theorem round (x : ℝ) : ∃ q : ℚ, |x| ≤ q ∧ (q : ℝ) ≤ 2 * |x| := by
  by_cases hx : x = 0
  · exact ⟨0, by simp [hx]⟩
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (show |x| < 2 * |x| by
    linarith [abs_pos.mpr hx])
  exact ⟨q, hq.le, hq'.le⟩

private theorem upper
    (hs : ∀ (I : Type) (f : I → X → ℕ),
      (∀ i j, (∀ᶠ x in (p : Filter X), f i x = f j x) → i = j) → #I ≤ 𝔠) :
    #(range (ar p)) ≤ 𝔠 := by
  classical
  choose q hq hq' using round
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ℚ
  let r (C : range (ar p)) : X → ℝ := C.property.choose
  have hr (C : range (ar p)) : ar p (r C) = C := C.property.choose_spec
  have sub (f g : X → ℝ)
      (h : ∀ᶠ x in (p : Filter X), q (f x) = q (g x)) : ar p f ⊆ ar p g := by
    rintro w ⟨n, hn⟩
    refine ⟨2 * n, ?_⟩
    filter_upwards [hn, h] with x hx heq
    have h1 : |g x| ≤ 2 * |f x| := (hq _).trans (heq ▸ hq' _)
    have h2 : |f x| ≤ 2 * |g x| := (hq _).trans (heq.symm ▸ hq' _)
    push_cast
    constructor
    · linarith [hx.1]
    · linarith [hx.2, mul_le_mul_of_nonneg_left h2 (Nat.cast_nonneg (α := ℝ) n)]
  refine hs _ (fun C x ↦ e (q (r C x))) fun C D h ↦ Subtype.ext ?_
  rw [← hr, ← hr D]
  exact Subset.antisymm (sub _ _ (h.mono fun _ h ↦ he h))
    (sub _ _ (h.mono fun _ h ↦ (he h).symm))

include hx hu in
private theorem diagonal : 𝔠 < #(range (cl p)) := by
  classical
  let L := (𝔠 : Cardinal.{0}).ord.ToType
  obtain ⟨e⟩ : Nonempty (X ≃ L) := Cardinal.eq.mp (hx.trans (mk_ord_toType _).symm)
  have hlt (i : L) : #(Iio i) < 𝔠 :=
    (mk_Iio_lt i (by simp [L])).trans_eq (mk_ord_toType 𝔠)
  have tail (i : L) : {x | i < e x} ∈ p := by
    by_contra h
    have h' : e ⁻¹' Iic i ∈ p :=
      mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr h)
        fun x hx ↦ (show e x ≤ i from not_lt.mp hx)
    have hh := hu _ h'
    rw [mk_preimage_equiv, hx, ← insert_Iio] at hh
    exact ((mk_insert_le).trans_lt (add_lt_of_lt aleph0_lt_continuum.le (hlt i)
      (one_lt_aleph0.trans aleph0_lt_continuum))).ne hh
  by_contra! h
  obtain ⟨j⟩ := (Cardinal.le_def _ _).mp (h.trans (mk_ord_toType _).ge)
  let r (C : range (cl p)) : X → ℝ := C.property.choose
  have ht (x : X) : ∃ t : ℝ, ∀ C : range (cl p), j C < e x → r C x ≠ t := by
    let W := j ⁻¹' Iio (e x)
    have hs : #W < 𝔠 := (mk_preimage_of_injective j _ j.injective).trans_lt (hlt (e x))
    by_contra! h
    have cov : (univ : Set ℝ) ⊆ (fun C ↦ r C x) '' W := fun t _ ↦ h t
    exact hs.not_ge (mk_real.ge.trans (mk_univ.ge.trans
      ((mk_le_mk_of_subset cov).trans mk_image_le)))
  choose u hu' using ht
  let C : range (cl p) := ⟨cl p u, mem_range_self _⟩
  have hC : cl p (r C) = cl p u := C.property.choose_spec
  have hm : u ∈ cl p (r C) := hC.symm ▸ (show u ∈ cl p u from Eventually.of_forall fun _ ↦ rfl)
  obtain ⟨x, hx, hle⟩ := p.nonempty_of_mem (inter_mem hm (tail (j C)))
  exact hu' x C hle hx

include hx hu in
/-- A uniform ultrafilter on a set of size continuum with a small natural-number
ultrapower suffices for the strict gap. -/
public theorem of_small_ultrapower
    (hs : ∀ (I : Type) (f : I → X → ℕ),
      (∀ i j, (∀ᶠ x in (p : Filter X), f i x = f j x) → i = j) → #I ≤ 𝔠) :
    UltrapowerRealsExceedsArchimedeanQuotient := by
  have ha : {C | ∃ f, C = ar p f} = range (ar p) := by
    ext C
    exact exists_congr fun f ↦ eq_comm
  have hc : {C | ∃ f, C = cl p f} = range (cl p) := by
    ext C
    exact exists_congr fun f ↦ eq_comm
  refine ⟨X, p, aleph0_le_mk_iff.mp (hx ▸ aleph0_lt_continuum.le), hu, ?_, ?_⟩
  · change #{C | ∃ f, C = ar p f} < #{C | ∃ f, C = cl p f}
    rw [ha, hc]
    exact (upper p hs).trans_lt (diagonal p hx hu)
  · change #{C | ∃ f, C = ar p f} = 𝔠
    rw [ha]
    exact le_antisymm (upper p hs) (lower p hx hu)

end Cardinality

open Forcing Forcing.TransitiveModel

private abbrev Z := ZFSet.{0}

private def Active (G d x : Z) := ZFSet.pair (apply d x) (zfNat 1) ∈ G

private def Internal (M : Set Z) [TransitiveModel M] : Prop :=
  ∃ Y ∈ M, ∃ K ∈ M, ∃ U ∈ M, ∃ D ∈ M, ∃ G ∈ M, ∃ T ∈ M, ∃ j ∈ M,
    ZFSet.IsOrdinal K ∧ ZFSet.IsFunc Y K j ∧ HasInjectionIn M K (powersetIn M ZFSet.omega) ∧
    HasInjectionIn M (powersetIn M ZFSet.omega) Y ∧ HasInjectionIn M Y K ∧
    HasInjectionIn M T K ∧ Y ∈ U ∧ (∀ A ∈ U, A ⊆ Y) ∧
    (∀ A ∈ U, ∀ B ∈ U, ∃ W ∈ U, W ⊆ A ∧ W ⊆ B) ∧
    (∀ W ∈ powersetIn M Y, ¬ HasInjectionIn M Y W → ∃ A ∈ U, ∀ x ∈ A, x ∉ W) ∧
    (∀ i ∈ K, ∀ d ∈ D, ∃ t ∈ T, ∀ z ∈ M, z ∈ t ↔
      ∃ y ∈ Y, apply j y ∈ i ∧ z = ZFSet.pair y (apply d y)) ∧
    (∀ A ∈ U, ∀ s ∈ M, ∀ t ∈ M, FinitePartIn M D s → FinitePartIn M D t →
      (∀ d ∈ s, d ∉ t) → ∃ x ∈ A, (∀ d ∈ s, Active G d x) ∧ (∀ d ∈ t, ¬ Active G d x)) ∧
    (∀ f ∈ funsIn M Y ZFSet.omega, ∃ A ∈ U, ∃ u ∈ funsIn M ZFSet.omega D, ∃ i ∈ K,
      (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, apply u n ≠ apply u m →
        ∃ y ∈ Y, apply j y ∈ i ∧ apply (apply u n) y ≠ apply (apply u m) y) ∧
      ∀ x ∈ A, ∃ k ∈ ZFSet.omega, ∀ y ∈ A, (∀ n ∈ k,
        Active G (apply u n) y ↔ Active G (apply u n) x) → apply f y = apply f x)

set_option maxHeartbeats 5000000 in
-- The sentence combines several nested tests under seven existential parameters.
private theorem sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ Internal M) := by
  unfold Internal Active
  zf_sentence

/-- A filter base together with independent bits continuously reading each function
into the natural numbers and coherent labels separating its coordinates. -/
public def Hypothesis : Prop := Internal Set.univ

private theorem extract (h : Hypothesis) :
    ∃ (X D L T : Type) (_ : LinearOrder L), Nonempty (Panel X D L T) := by
  classical
  obtain ⟨Y, -, K, -, U, -, D, -, G, -, T, -, j, -, ho, -, hk, hcy, hy, ht, hu, sub, down,
    small, tag, free, read⟩ := h
  obtain ⟨X, ⟨x⟩⟩ := UniverseCode.exists_type Y
  obtain ⟨B, ⟨b⟩⟩ := UniverseCode.exists_type D
  obtain ⟨W, ⟨w⟩⟩ := UniverseCode.exists_type T
  let l := UniverseCode.ord ho.toZFSet_rank_eq.symm
  let L := K.rank.ToType
  have hcard : ZFSet.card (powersetIn univ ZFSet.omega.{0}) = 𝔠 := by
    rw [powersetIn_univ, card_powerset_omega]
  have hK := (hasInjectionIn_univ_iff.mp hk).trans hcard.le
  have hY := (hasInjectionIn_univ_iff.mp hy).trans hK
  have he : #X = 𝔠 :=
    x.card_eq.symm.trans (le_antisymm hY (hcard.ge.trans (hasInjectionIn_univ_iff.mp hcy)))
  let F : Filter X :=
    { sets := {A | ∃ B ∈ U, x.preim B ⊆ A}
      univ_sets := ⟨_, hu, subset_univ _⟩
      sets_of_superset := by rintro _ _ ⟨B, hb, h⟩ h'; exact ⟨B, hb, h.trans h'⟩
      inter_sets := by
        rintro _ _ ⟨A, ha, sa⟩ ⟨B, hb, sb⟩
        obtain ⟨C, hc, ac, bc⟩ := down A ha B hb
        exact ⟨C, hc, fun _ h ↦ ⟨sa (ac h), sb (bc h)⟩⟩ }
  have tags (i : L) (d : B) := (w.ex_iff).mp (tag _ (l.mem i) _ (b.mem d))
  choose t htag using tags
  have same (i : L) (d e : B) : t i d = t i e ↔
      ∀ y ∈ Y, apply j y ∈ l.enc i → apply (b.enc d) y = apply (b.enc e) y := by
    constructor
    · intro eq y hy hi
      have h := (htag i d _ (mem_univ _)).mpr ⟨y, hy, hi, rfl⟩
      rw [eq] at h
      obtain ⟨z, _, _, hh⟩ := (htag i e _ (mem_univ _)).mp h
      obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp hh
      exact he
    · intro he
      apply w.inj
      ext z
      rw [htag i d z (mem_univ _), htag i e z (mem_univ _)]
      exact exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun hi ↦ by
        rw [he y hy hi]
  let bit (d : B) (a : X) := decide (Active G (b.enc d) (x.enc a))
  refine ⟨X, B, L, W, inferInstance, ⟨F, he, ?_, l.card_eq.ge.trans hK,
    w.card_eq.ge.trans ((hasInjectionIn_univ_iff.mp ht).trans hK), t, ?_, bit, ?_, ?_⟩⟩
  · intro A ha
    obtain ⟨C, hc, hm⟩ := small _ (x.pow.mem A) fun hn ↦ ha.not_ge (by
      change HasInjectionIn univ Y (x.subsetCode A) at hn
      rwa [hasInjectionIn_univ_iff, x.card_eq, x.card_subsetCode] at hn)
    exact ⟨C, hc, fun _ hz h ↦ hm _ hz (x.enc_mem.mpr h)⟩
  · intro i i' hi d e eq
    exact (same i d e).mpr fun y hy h ↦
      (same i' d e).mp eq y hy
        ((UniverseCode.ord_subset_ord (h := ho.toZFSet_rank_eq.symm)).mpr hi h)
  · rintro _ ⟨A, ha, hs⟩ s a
    obtain ⟨z, hz, ht, hf⟩ := free A ha _ (mem_univ _) _ (mem_univ _)
      (b.finitePart_iff.mpr (s.finite_toSet.subset (sep_subset _ (fun d ↦ a d = true))))
      (b.finitePart_iff.mpr (s.finite_toSet.subset (sep_subset _ (fun d ↦ a d = false))))
      (by
        intro d hd hd'
        obtain ⟨i, hi, rfl⟩ := b.mem_subsetCode.mp hd
        exact (by decide : true ≠ false) (hi.2.symm.trans (b.enc_mem.mp hd').2))
    obtain ⟨i, rfl⟩ := (x.mem_iff z).mp (sub A ha hz)
    refine ⟨i, hs hz, fun d hd ↦ ?_⟩
    unfold bit
    cases hv : a d
    · exact decide_eq_false (hf _ (b.enc_mem.mpr ⟨hd, hv⟩))
    · exact decide_eq_true (ht _ (b.enc_mem.mpr ⟨hd, hv⟩))
  · intro f
    obtain ⟨A, ha, u, hu, i, hi, hsep, hr⟩ := read _ ((x.maps UniverseCode.nat).mem f)
    obtain ⟨v, rfl⟩ := ((UniverseCode.nat.maps b).mem_iff _).mp hu
    obtain ⟨i, rfl⟩ := (l.mem_iff _).mp hi
    change ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      apply (UniverseCode.nat.graph b v) n ≠ apply (UniverseCode.nat.graph b v) m → _ at hsep
    refine ⟨i, v, x.preim A, ⟨_, ha, Subset.rfl⟩, ?_, ?_⟩
    · intro n m hh
      by_contra hn
      have hne := hsep _ (UniverseCode.nat.mem n) _ (UniverseCode.nat.mem m) (by
        rw [UniverseCode.apply_graph, UniverseCode.apply_graph]; exact b.inj.ne hn)
      obtain ⟨y, hy, hi, hd⟩ := hne
      change apply (apply (UniverseCode.nat.graph b v) (UniverseCode.nat.enc n)) y ≠
        apply (apply (UniverseCode.nat.graph b v) (UniverseCode.nat.enc m)) y at hd
      rw [UniverseCode.apply_graph, UniverseCode.apply_graph] at hd
      exact hd ((same _ _ _).mp hh y hy hi)
    · intro a ha
      obtain ⟨k, hk, hm⟩ := hr _ ha
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      refine ⟨k, fun y hy h ↦ ?_⟩
      have eq := hm _ hy (by
        intro n hn
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hn)
        have := h n (zfNat_mem_iff.mp hn)
        change Active G (apply (UniverseCode.nat.graph b v) (UniverseCode.nat.enc n)) _ ↔
          Active G (apply (UniverseCode.nat.graph b v) (UniverseCode.nat.enc n)) _
        rw [UniverseCode.apply_graph]
        exact ⟨fun ht ↦ of_decide_eq_true (this.symm.trans (decide_eq_true ht)),
          fun ht ↦ of_decide_eq_true (this.trans (decide_eq_true ht))⟩)
      change apply (x.graph UniverseCode.nat f) (x.enc y) =
        apply (x.graph UniverseCode.nat f) (x.enc a) at eq
      rw [x.apply_graph, x.apply_graph] at eq
      exact UniverseCode.nat.inj eq

/-- A uniform ultrafilter witnessing the requested strict gap. -/
public theorem proved (h : Hypothesis) : UltrapowerRealsExceedsArchimedeanQuotient := by
  obtain ⟨X, D, L, T, _, ⟨P⟩⟩ := extract h
  obtain ⟨p, hp, hs⟩ := P.small
  exact of_small_ultrapower p P.size hp hs

namespace Ground

private structure World (M : Set Z) [TransitiveModel M] (K U : Z) : Prop where
  sc : IsSupercompactIn M K
  u : IsNormalFineKappaCompleteUltrafilterIn M K K U

variable {M : Set Z} [TransitiveModel M] {K U : Z}
variable (H : World M K U)

local notation "Y" => pKappaLambdaIn M K K
local notation "C" => ZFSet.prod K ZFSet.omega
local notation "Ω" => (ZFSet.omega : Z)
local notation "W" => funsIn M Y C

include H

private theorem ym : Y ∈ M := pKappaLambdaIn_mem H.sc.1 H.sc.1

private theorem cm : C ∈ M := prod_mem H.sc.1 omega_mem

private theorem full {A : Z} (ha : A ∈ U) : HasInjectionIn M K A := by
  have h := H.sc
  have u := H.u
  obtain ⟨haM, hs⟩ := u.mem_subset_pKappaLambda h.1 h.1 ha
  by_contra hn
  obtain ⟨α, hα, hαi⟩ := hasInjectionIn_sUnion_lt_of_regular h.1 h.2.2.1 h.2.1 haM
    (exists_mem_hasInjectionIn_of_not_hasInjectionIn h.1 h.2.2.1.1.1 haM hn)
    fun x hx ↦ ((mem_pKappaLambdaIn h.1).mp (hs hx)).2.2
  have sub : K ⊆ ZFSet.sUnion A := by
    intro x hx
    obtain ⟨z, hz⟩ := u.nonempty_of_mem (u.inter_mem _ ha _ (u.fine x hx))
    obtain ⟨hzA, hzx⟩ := ZFSet.mem_inter.mp hz
    exact ZFSet.mem_sUnion.mpr ⟨z, hzA, (ZFSet.mem_sep.mp hzx).2⟩
  exact h.2.2.1.1.2 _ hα (hasInjectionIn_trans h.1 (sUnion_mem haM) (trans h.1 hα)
    (hasInjectionIn_of_subset h.1 sub) hαi)

private theorem ym_sub : Y ⊆ vStageIn M K := by
  intro y hy
  obtain ⟨hm, hs, hsmall⟩ := (mem_pKappaLambdaIn H.sc.1).mp hy
  exact mem_vStageIn_of_subset_and_small H.sc.1 H.sc.2.1 H.sc.2.2.1 hm
    (fun z hz ↦ (mem_vStageIn_iff H.sc.1 H.sc.2.2.1.1.1).mpr
      ⟨trans hm hz, ZFSet.rank_lt_of_mem (hs hz)⟩) hsmall

private theorem yk : HasInjectionIn M Y K :=
  hasInjectionIn_trans (ym H) (vStageIn_mem H.sc.1) H.sc.1
    (hasInjectionIn_of_subset (ym H) (ym_sub H))
    (hasInjectionIn_vStageIn_kappa_of_isSupercompactIn H.sc)

private theorem inter {D : Z} (hd : D ∈ M) (hc : IsCountableIn M D)
    {R : Z → Z → Prop} (hr : Definable2 M R)
    (hh : ∀ d ∈ D, ∃ A ∈ U, ∀ y ∈ A, R d y) :
    ∃ A ∈ U, ∀ d ∈ D, ∀ y ∈ A, R d y := by
  obtain rfl | ⟨d, hd'⟩ := ZFSet.eq_empty_or_nonempty D
  · exact ⟨_, H.u.top_mem, fun d h ↦ (ZFSet.notMem_empty d h).elim⟩
  obtain ⟨e, he, hen, hes⟩ := hasSurjectionIn_of_hasInjectionIn hd omega_mem hd' hc
  obtain ⟨g, hg, hgn, hv⟩ := exists_selector_of_definable omega_mem H.u.mem
    (P := fun i A ↦ ∀ y ∈ A, R (apply e i) y) (by zfdef [hr]) fun i hi ↦
      hh _ (apply_mem_codomain hen hi)
  refine ⟨_, H.u.kappa_complete Ω H.sc.2.1 g hg hgn, fun d hd y hy ↦ ?_⟩
  obtain ⟨i, hi, hie⟩ := hes d hd
  have eq := apply_eq_of_mem (isFunction_of_isFunc hen) hie
  exact eq ▸ hv i hi y ((ZFSet.mem_sep.mp hy).2 i hi)

-- Countable completeness stabilizes a whole ground family of tests on a single set.
private theorem same {D : Z} (hd : D ∈ M) (hc : IsCountableIn M D)
    {R : Z → Z → Prop} (hr : Definable2 M R) :
    ∃ A ∈ U, ∀ d ∈ D, ∀ x ∈ A, ∀ y ∈ A, R d x ↔ R d y := by
  have hy := ym H
  obtain ⟨A, ha, hh⟩ := inter H hd hc
    (R := fun d x ↦ R d x ↔ ∃ B ∈ U, ∀ z ∈ B, R d z)
    (by have := H.u.mem; zfdef [hr]) fun d hd' ↦ by
      have hdm := trans hd hd'
      by_cases h : ∃ B ∈ U, ∀ z ∈ B, R d z
      · obtain ⟨B, hb, hs⟩ := h
        exact ⟨_, hb, fun x hx ↦ iff_of_true (hs x hx) ⟨_, hb, hs⟩⟩
      · have hsep := sep_mem_of_definable (P := fun x ↦ R d x) (by zfdef [hr]) hy
        have hn : ZFSet.sep (R d) Y ∉ U :=
          fun h' ↦ h ⟨_, h', fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩
        refine ⟨_, (H.u.sdiff_mem_iff H.sc.1 H.sc.1 hsep ZFSet.sep_subset).mpr hn,
          fun x hx ↦ iff_of_false (fun hh ↦ ?_) h⟩
        exact (ZFSet.mem_sdiff.mp hx).2 (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hx).1, hh⟩)
  exact ⟨A, ha, fun d hd x hx y hy ↦ (hh d hd x hx).trans (hh d hd y hy).symm⟩


private def EqU (U d e : Z) := ∃ B ∈ U, ∀ x ∈ B, apply d x = apply e x

private def Varies (U d : Z) := ¬ ∃ B ∈ U, ∃ a ∈ C, ∀ x ∈ B, apply d x = a

private structure Reps (D : Z) : Prop where
  mem : D ∈ M
  sub : D ⊆ W
  fresh : ∀ d ∈ D, Varies (K := K) U d
  sep : ∀ d ∈ D, ∀ e ∈ D, EqU U d e → d = e
  rep : ∀ d ∈ W, Varies (K := K) U d → ∃ e ∈ D, EqU U d e

private theorem exists_reps : ∃ D : Z, Reps (M := M) (K := K) (U := U) D := by
  have hw := funsIn_mem (ym H) (cm H)
  have hu := H.u.mem
  have hc := cm H
  let V := ZFSet.sep (Varies (K := K) U) W
  have hv : V ∈ M := sep_mem_of_definable (by unfold Varies; zfdef) hw
  let E (d : Z) := ZFSet.sep (fun e ↦ EqU U d e) V
  have hem {d : Z} (hd : d ∈ V) : E d ∈ M := by
    have := trans hv hd
    exact sep_mem_of_definable (by unfold EqU; zfdef) hv
  let S := ZFSet.sep (fun a ↦ ∃ d ∈ V, ∀ e ∈ V, e ∈ a ↔ EqU U d e) (powersetIn M V)
  have hs : S ∈ M := sep_mem_of_definable (by unfold EqU; zfdef) (powersetIn_mem hv)
  have hE {d : Z} (hd : d ∈ V) : E d ∈ S := ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hv).mpr ⟨hem hd, ZFSet.sep_subset⟩, d, hd, fun _ h ↦
      ZFSet.mem_sep.trans (and_iff_right h)⟩
  obtain ⟨g, hg, hgn, hgv⟩ := exists_selector_of_definable hs hv
    (P := fun a e ↦ e ∈ a) (by zfdef) fun a ha ↦ by
      obtain ⟨-, d, hd, he⟩ := ZFSet.mem_sep.mp ha
      exact ⟨d, hd, (he d hd).mpr ⟨_, H.u.top_mem, fun _ _ ↦ rfl⟩⟩
  have incl : ran g ⊆ V := ran_subset_of_isFunc hgn
  have heq {d e : Z} (h : EqU U d e) : E d = E e := by
    obtain ⟨A, ha, eq⟩ := h
    ext z
    simp only [E, ZFSet.mem_sep]
    apply and_congr_right
    intro _
    constructor
    · rintro ⟨B, hb, h⟩
      exact ⟨_, H.u.inter_mem _ ha _ hb, fun x hx ↦
        (eq x (ZFSet.mem_inter.mp hx).1).symm.trans (h x (ZFSet.mem_inter.mp hx).2)⟩
    · rintro ⟨B, hb, h⟩
      exact ⟨_, H.u.inter_mem _ ha _ hb, fun x hx ↦
        (eq x (ZFSet.mem_inter.mp hx).1).trans (h x (ZFSet.mem_inter.mp hx).2)⟩
  have fix {d : Z} (h : d ∈ ran g) : apply g (E d) = d := by
    obtain ⟨a, ha, rfl⟩ := (CohenSymmetry.range_iff hgn).mp h
    obtain ⟨hh, d, hd, eq⟩ := ZFSet.mem_sep.mp ha
    have hEq : E d = a := by
      have sub := ((mem_powersetIn hv).mp hh).2
      ext e
      exact ZFSet.mem_sep.trans ⟨fun h ↦ (eq e h.1).mpr h.2,
        fun h ↦ ⟨sub h, (eq e (sub h)).mp h⟩⟩
    rw [← heq ((eq _ (apply_mem_codomain hgn ha)).mp (hgv a ha)), hEq]
  refine ⟨ran g, ran_mem hg, fun _ h ↦ (ZFSet.mem_sep.mp (incl h)).1,
    fun _ h ↦ (ZFSet.mem_sep.mp (incl h)).2, fun d hd e he h ↦ ?_, ?_⟩
  · exact (fix hd).symm.trans ((congrArg (apply g) (heq h)).trans (fix he))
  · intro d hd h
    have hm := hE (d := d) (ZFSet.mem_sep.mpr ⟨hd, h⟩)
    exact ⟨_, apply_mem_ran_of_isFunc hgn hm, (ZFSet.mem_sep.mp (hgv _ hm)).2⟩


variable {D j : Z} (R : Reps (M := M) (K := K) (U := U) D)

private theorem rep_inhabited (hj : j ∈ M) (hi : IsInjection Y K j)
    (r : Reps (M := M) (K := K) (U := U) D) : ∃ d, d ∈ D := by
  have hy := ym H
  have hc := cm H
  obtain ⟨g, hg, hgn, hv⟩ := exists_selector_of_definable hy hc
    (P := fun x z ↦ z = ZFSet.pair (apply j x) ∅) (by zfdef)
    fun x hx ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hi.1 hx, ZFSet.omega_zero⟩, rfl⟩
  obtain ⟨d, hd, -⟩ := r.rep g ((mem_funsIn hy hc).mpr ⟨hg, hgn⟩) (by
    rintro ⟨B, hb, a, -, he⟩
    obtain ⟨bm, bs⟩ := H.u.mem_subset_pKappaLambda H.sc.1 H.sc.1 hb
    have hc : IsCountableIn M B :=
      hasInjectionIn_of_selector bm omega_mem (P := fun _ z ↦ z = ∅) (by zfdef)
        (fun _ _ ↦ ⟨_, ZFSet.omega_zero, rfl⟩) fun x hx y hy _ _ _ _ ↦ by
          apply hi.apply_inj (bs hx) (bs hy)
          exact (ZFSet.pair_inj.mp (((hv x (bs hx)).symm.trans (he x hx)).trans
            ((he y hy).symm.trans (hv y (bs hy))))).1
    exact H.sc.2.2.1.1.2 _ H.sc.2.1 (hasInjectionIn_trans H.sc.1 bm omega_mem (full H hb) hc))
  exact ⟨d, hd⟩

include R

private theorem differs {d e : Z} (hd : d ∈ D) (he : e ∈ D) (hne : d ≠ e) :
    ∃ A ∈ U, ∀ x ∈ A, apply d x ≠ apply e x := by
  have hdm := trans R.mem hd
  have hem := trans R.mem he
  have hs : ZFSet.sep (fun y ↦ apply d y = apply e y) Y ∈ M :=
    sep_mem_of_definable (by zfdef) (ym H)
  exact ⟨_, (H.u.sdiff_mem_iff H.sc.1 H.sc.1 hs ZFSet.sep_subset).mpr
    (fun h ↦ hne (R.sep _ hd _ he ⟨_, h, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩)),
    fun x hx eq ↦ (ZFSet.mem_sdiff.mp hx).2
      (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hx).1, eq⟩)⟩

private theorem avoids {d a : Z} (hd : d ∈ D) (ha : a ∈ C) :
    ∃ A ∈ U, ∀ x ∈ A, apply d x ≠ a := by
  have hdm := trans R.mem hd
  have ham := trans (cm H) ha
  have hs : ZFSet.sep (fun y ↦ apply d y = a) Y ∈ M :=
    sep_mem_of_definable (by zfdef) (ym H)
  exact ⟨_, (H.u.sdiff_mem_iff H.sc.1 H.sc.1 hs ZFSet.sep_subset).mpr
    (fun h ↦ R.fresh _ hd ⟨_, h, a, ha, fun _ hz ↦ (ZFSet.mem_sep.mp hz).2⟩),
    fun x hx eq ↦ (ZFSet.mem_sdiff.mp hx).2
      (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hx).1, eq⟩)⟩

omit R in
private theorem meet {α : Type*} {s : Set α} (hs : s.Finite) (Q : α → Z → Prop)
    (h : ∀ d ∈ s, ∃ A ∈ U, ∀ x ∈ A, Q d x) :
    ∃ A ∈ U, ∀ d ∈ s, ∀ x ∈ A, Q d x := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, H.u.top_mem, by simp⟩
  | @insert d t _ _ ih =>
    obtain ⟨B, hb, he⟩ := ih fun e he ↦ h e (Set.mem_insert_of_mem d he)
    obtain ⟨A, ha, hd⟩ := h d (Set.mem_insert _ _)
    refine ⟨_, H.u.inter_mem A ha B hb, ?_⟩
    rintro e (rfl | he') x hx
    · exact hd _ (ZFSet.mem_inter.mp hx).1
    · exact he e he' x (ZFSet.mem_inter.mp hx).2

variable {G : Set Z} (hg : IsGeneric (cohenPoset M K H.sc.1) G)

private theorem fresh {A p : Z} (ha : A ∈ U) (hp : p ∈ (cohenPoset M K H.sc.1).P)
    {s : Set Z} (hs : s.Finite) (hd : ∀ d ∈ s, d ∈ D) :
    ∃ x ∈ A, (∀ d ∈ s, apply d x ∉ dom p) ∧ InjOn (fun d ↦ apply d x) s := by
  have hfin := ((mem_cohenPoset_P H.sc.1).mp hp).2.2.2.finite
  obtain ⟨B, hb, he⟩ := meet H hs
    (fun d x ↦ apply d x ∉ dom p ∧ ∀ e ∈ s, d ≠ e → apply d x ≠ apply e x)
    fun d h ↦ by
      obtain ⟨E, he, ha⟩ := meet H hfin (fun a x ↦ apply d x ≠ a) fun a ha ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        exact avoids H R (hd d h) (ZFSet.pair_mem_prod.mp
          (((mem_cohenPoset_P H.sc.1).mp hp).2.1 hb)).1
      obtain ⟨F, hf, hf'⟩ := meet H hs (fun e x ↦ d ≠ e → apply d x ≠ apply e x)
        fun e h' ↦ by
          by_cases eq : d = e
          · exact ⟨_, H.u.top_mem, fun _ _ ne ↦ (ne eq).elim⟩
          obtain ⟨F, hf, hh⟩ := differs H R (hd d h) (hd e h') eq
          exact ⟨_, hf, fun _ hx _ ↦ hh _ hx⟩
      refine ⟨_, H.u.inter_mem E he F hf, fun x hx ↦ ⟨?_, fun e h ↦ ?_⟩⟩
      · exact fun hm ↦ ha _ hm _ (ZFSet.mem_inter.mp hx).1 rfl
      · exact hf' _ h _ (ZFSet.mem_inter.mp hx).2
  obtain ⟨x, hx⟩ := H.u.nonempty_of_mem (H.u.inter_mem A ha B hb)
  obtain ⟨hx, hx'⟩ := ZFSet.mem_inter.mp hx
  exact ⟨x, hx, fun d hd ↦ (he d hd x hx').1,
    fun d hd e he' eq ↦ by_contra fun hn ↦ (he d hd x hx').2 e he' hn eq⟩

omit H R in
private theorem assign (hk : K ∈ M) {p : Z} (hp : p ∈ (cohenPoset M K hk).P)
    {s : Set Z} (hs : s.Finite) (z b : Z → Z) (hz : ∀ d ∈ s, z d ∈ C)
    (hb : ∀ d ∈ s, b d ∈ zfNat 2) (hn : ∀ d ∈ s, z d ∉ dom p) (hi : InjOn z s) :
    ∃ q ∈ (cohenPoset M K hk).P, p ⊆ q ∧ (∀ d ∈ s, ZFSet.pair (z d) (b d) ∈ q) ∧
      ∀ a ∈ dom q, a ∈ dom p ∨ a ∈ z '' s := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨p, hp, fun _ hx ↦ hx, by simp⟩
  | @insert d t hd _ ih =>
    have sub := Set.subset_insert d t
    have hm := Set.mem_insert d t
    obtain ⟨q, hq, hsub, he, hh⟩ := ih (fun _ h ↦ hz _ (sub h)) (fun _ h ↦ hb _ (sub h))
      (fun _ h ↦ hn _ (sub h)) (hi.mono sub)
    have hnot : z d ∉ dom q := by
      intro h
      rcases hh _ h with h | ⟨e, het, eq⟩
      · exact hn d hm h
      exact hd (hi (sub het) hm eq ▸ het)
    refine ⟨_, insert_mem_cohenPoset hk hq (hz d hm) hnot (hb d hm),
      fun _ h ↦ ZFSet.mem_insert_iff.mpr (.inr (hsub h)), ?_, ?_⟩
    · rintro _ (rfl | h)
      · exact ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_iff.mpr (.inr (he _ h))
    · intro a ha
      obtain ⟨b, hb⟩ := mem_dom.mp ha
      rcases ZFSet.mem_insert_iff.mp hb with h | h
      · exact .inr ⟨_, hm, (ZFSet.pair_inj.mp h).1.symm⟩
      exact (hh _ (mem_dom.mpr ⟨_, h⟩)).imp_right (fun hx ↦ image_mono sub hx)

private noncomputable def bits {M : Set Z} [TransitiveModel M] (p : ForcingPoset M)
    (G : Set Z) := ZFSet.sUnion (genericSet p G)

omit R in
private theorem test (hg : IsGeneric (cohenPoset M K H.sc.1) G) {p a b : Z}
    (hp : p ∈ G) (hb : ZFSet.pair a b ∈ p) :
    ZFSet.pair a (zfNat 1) ∈ bits (cohenPoset M K H.sc.1) G ↔ b = zfNat 1 := by
  constructor
  · intro h
    obtain ⟨q, hq, he⟩ := ZFSet.mem_sUnion.mp h
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hp ((mem_genericSet hg.subset).mp hq)
    exact ((mem_cohenPoset_P H.sc.1).mp (hg.subset hr)).2.2.1.2 _ _ _
      (((cohenPoset_le_iff H.sc.1).mp hrp).2.2 hb) (((cohenPoset_le_iff H.sc.1).mp hrq).2.2 he)
  · rintro rfl
    exact ZFSet.mem_sUnion.mpr ⟨_, (mem_genericSet hg.subset).mpr hp, hb⟩

omit R in
private theorem passes (hg : IsGeneric (cohenPoset M K H.sc.1) G) {p : Z}
    (hp : p ∈ (cohenPoset M K H.sc.1).P)
    (h : ∀ a b, ZFSet.pair a b ∈ p →
      (ZFSet.pair a (zfNat 1) ∈ bits (cohenPoset M K H.sc.1) G ↔ b = zfNat 1)) : p ∈ G := by
  refine hg.mem_of_compat hp fun q hq ↦ cohenPoset_union_compat H.sc.1 (hg.subset hq) hp ?_
  intro a b c hb hc
  have h1 := ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P H.sc.1).mp (hg.subset hq)).2.1 hb)
  have h2 := ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P H.sc.1).mp hp).2.1 hc)
  have iff := (test H hg hq hb).symm.trans (h a c hc)
  rcases mem_zfNat_two_iff.mp h1.2 with a | a
  · rcases mem_zfNat_two_iff.mp h2.2 with b | b
    · exact a.trans b.symm
    · exact (iff.mpr b).trans b.symm
  exact a.trans (iff.mp a).symm

private theorem independent (hg : IsGeneric (cohenPoset M K H.sc.1) G)
    {A s t : Z} (ha : A ∈ U) (hs : s ∈ finSubsetsIn M D)
    (ht : t ∈ finSubsetsIn M D) (h : ∀ d ∈ s, d ∉ t) :
    let g := bits (cohenPoset M K H.sc.1) G
    ∃ x ∈ A, (∀ d ∈ s, Active g d x) ∧ (∀ d ∈ t, ¬ Active g d x) := by
  classical
  intro g
  obtain ⟨sm, ss, sf⟩ := (mem_finSubsetsIn R.mem).mp hs
  obtain ⟨tm, ts, tf⟩ := (mem_finSubsetsIn R.mem).mp ht
  obtain ⟨am, asub⟩ := H.u.mem_subset_pKappaLambda H.sc.1 H.sc.1 ha
  have h1 := zfNat_mem (M := M) 1
  obtain ⟨p, hp, ⟨x, hx, hpos, hneg⟩, -⟩ := hg.meets_definable_denseBelow hg.one_mem
    (Q := fun q ↦ ∃ x ∈ A, (∀ d ∈ s, ZFSet.pair (apply d x) (zfNat 1) ∈ q) ∧
      (∀ d ∈ t, ZFSet.pair (apply d x) ∅ ∈ q)) (by zfdef) fun p hp _ ↦ by
      let B := {d | d ∈ s} ∪ {d | d ∈ t}
      have hb : B.Finite := sf.finite.union tf.finite
      have sub (d : Z) (hd : d ∈ B) : d ∈ D := hd.elim (fun h ↦ ss h) fun h ↦ ts h
      obtain ⟨x, hx, he, hi⟩ := fresh H R ha hp hb sub
      let b (d : Z) := if d ∈ s then zfNat 1 else (∅ : Z)
      obtain ⟨q, hq, hsub, hv, -⟩ := assign H.sc.1 hp hb (fun d ↦ apply d x) b
        (fun d hd ↦ apply_mem_codomain ((mem_funsIn (ym H) (cm H)).mp
          (R.sub (sub d hd))).2 (asub hx))
        (fun d _ ↦ by unfold b; split <;> simp [mem_zfNat_two_iff]) he hi
      refine ⟨_, hq, (cohenPoset_le_iff H.sc.1).mpr ⟨hq, hp, hsub⟩, x, hx, ?_, ?_⟩
      · exact fun d hd ↦ by simpa [b, hd] using hv d (.inl hd)
      · exact fun d hd ↦ by
          have hn : d ∉ s := fun hs ↦ h d hs hd
          simpa [b, hn] using hv d (.inr hd)
  refine ⟨x, hx, fun d hd ↦ (test H hg hp (hpos d hd)).mpr rfl, ?_⟩
  intro d hd h
  have e := (test H hg hp (hneg d hd)).mp h
  exact (ZFSet.notMem_empty _ (e.symm ▸ (zfNat_mem_iff.mpr (show 0 < 1 by decide) :
    zfNat.{0} 0 ∈ zfNat 1)))

private theorem separated {u : Z} (hj : ZFSet.IsFunc Y K j)
    (hu : u ∈ funsIn M Ω D) :
    ∃ i ∈ K, ∀ n ∈ Ω, ∀ m ∈ Ω, apply u n ≠ apply u m →
      ∃ y ∈ Y, apply j y ∈ i ∧ apply (apply u n) y ≠ apply (apply u m) y := by
  obtain ⟨um, uf⟩ := (mem_funsIn omega_mem R.mem).mp hu
  obtain ⟨A, ha, hh⟩ := inter H omega_mem isCountableIn_omega
    (R := fun n x ↦ ∀ m ∈ Ω, apply u n ≠ apply u m →
      apply (apply u n) x ≠ apply (apply u m) x) (by zfdef) fun n hn ↦ by
      have nm := trans (omega_mem (M := M)) hn
      obtain ⟨B, hb, hh⟩ := inter H omega_mem isCountableIn_omega
        (R := fun m x ↦ apply u n ≠ apply u m → apply (apply u n) x ≠ apply (apply u m) x)
        (by zfdef) fun m hm ↦ by
          by_cases he : apply u n = apply u m
          · exact ⟨_, H.u.top_mem, fun _ _ h ↦ (h he).elim⟩
          obtain ⟨B, hb, hh⟩ := differs H R (apply_mem_codomain uf hn) (apply_mem_codomain uf hm) he
          exact ⟨_, hb, fun _ h _ ↦ hh _ h⟩
      exact ⟨_, hb, fun x hx m hm ↦ hh m hm x hx⟩
  obtain ⟨y, hy⟩ := H.u.nonempty_of_mem ha
  have hy' := (H.u.mem_subset_pKappaLambda H.sc.1 H.sc.1 ha).2 hy
  have hlim := isLimitOrdinal_of_isCardinalIn H.sc.1 H.sc.2.2.1.1 H.sc.2.2.1.2.1
  exact ⟨_, hlim.2.2 _ (apply_mem_codomain hj hy'), fun n hn m hm ne ↦
    ⟨y, hy', ZFSet.mem_insert _ _, hh n hn _ hy m hm ne⟩⟩

-- On one measure-one set every column of the support enumeration is constant
-- or agrees with the representative of its class.
private theorem columns {a : Z} (ha : a ∈ funsIn M Y (funsIn M Ω C))
    (hd : ∃ d, d ∈ D) :
    ∃ u ∈ funsIn M Ω D, ∃ A ∈ U, ∀ n ∈ Ω,
      (∀ y ∈ A, apply (apply a y) n = apply (apply u n) y) ∨
      (∃ z ∈ C, ∀ y ∈ A, apply (apply a y) n = z) := by
  have hy := ym H
  have hc := cm H
  have hu := H.u.mem
  obtain ⟨am, af⟩ := (mem_funsIn hy (funsIn_mem omega_mem hc)).mp ha
  let rel (n d B : Z) := (∀ y ∈ B, apply (apply a y) n = apply d y) ∨
    (∃ z ∈ C, ∀ y ∈ B, apply (apply a y) n = z)
  obtain ⟨u, um, uf, hv⟩ := exists_selector_of_definable omega_mem R.mem
    (P := fun n d ↦ ∃ B ∈ U, rel n d B) (by unfold rel; zfdef) fun n hn ↦ by
      have nm := trans (omega_mem (M := M)) hn
      obtain ⟨g, gm, gf, gv⟩ := exists_selector_of_definable hy hc
        (P := fun y z ↦ z = apply (apply a y) n) (by zfdef) fun y h ↦
          ⟨_, apply_mem_codomain ((mem_funsIn omega_mem hc).mp (apply_mem_codomain af h)).2 hn, rfl⟩
      by_cases h : Varies (K := K) U g
      · obtain ⟨d, hd, B, hb, he⟩ := R.rep g ((mem_funsIn hy hc).mpr ⟨gm, gf⟩) h
        exact ⟨d, hd, _, hb, .inl fun y hy ↦
          (gv y ((H.u.mem_subset_pKappaLambda H.sc.1 H.sc.1 hb).2 hy)).symm.trans (he y hy)⟩
      · obtain ⟨B, hb, z, hz, he⟩ := not_not.mp h
        exact ⟨_, hd.choose_spec, _, hb, .inr ⟨z, hz, fun y hy ↦
          (gv y ((H.u.mem_subset_pKappaLambda H.sc.1 H.sc.1 hb).2 hy)).symm.trans (he y hy)⟩⟩
  obtain ⟨g, gm, gf, gv⟩ := exists_selector_of_definable omega_mem hu
    (P := fun n B ↦ rel n (apply u n) B) (by unfold rel; zfdef) hv
  refine ⟨_, (mem_funsIn omega_mem R.mem).mpr ⟨um, uf⟩, _,
    H.u.kappa_complete Ω H.sc.2.1 g gm gf, fun n hn ↦ ?_⟩
  rcases gv n hn with h | ⟨z, hz, h⟩
  · exact .inl fun y hy ↦ h y ((ZFSet.mem_sep.mp hy).2 n hn)
  · exact .inr ⟨z, hz, fun y hy ↦ h y ((ZFSet.mem_sep.mp hy).2 n hn)⟩

-- The first k coordinates with ones at s cover a condition witnessing the value n at y.
private def Match (F a y n k s : Z) : Prop :=
  ∃ p ∈ apply F (ZFSet.pair y n), ∀ z ∈ p, ∃ i ∈ k, ∃ b ∈ zfNat 2,
    z = ZFSet.pair (apply (apply a y) i) b ∧ (b = zfNat 1 ↔ i ∈ s)

omit R in
private theorem names {F : Z}
    (hf : F ∈ funsIn M (ZFSet.prod Y Ω) (antichainsIn M (cohenPoset M K H.sc.1))) :
    ∃ a ∈ funsIn M Y (funsIn M Ω C), ∀ y ∈ Y, ∀ n ∈ Ω, ∀ p ∈ apply F (ZFSet.pair y n),
      ∀ z ∈ dom p, ∃ i ∈ Ω, apply (apply a y) i = z := by
  let Q := cohenPoset M K H.sc.1
  have hc := cm H
  have hy := ym H
  have hw : Ω ∈ M := omega_mem
  have hp := Q.P_mem
  obtain ⟨fm, ff⟩ := (mem_funsIn (prod_mem hy hw) (antichainsIn_mem Q)).mp hf
  obtain ⟨a, am, af, av⟩ := exists_selector_of_definable hy (funsIn_mem hw hc)
    (P := fun y d ↦ ∀ n ∈ Ω, ∀ p ∈ apply F (ZFSet.pair y n),
      ∀ z ∈ dom p, ∃ i ∈ Ω, apply d i = z) (by zfdef) fun y hy' ↦ by
      have ym := trans hy hy'
      let A := ZFSet.sep (fun p ↦ ∃ n ∈ Ω, p ∈ apply F (ZFSet.pair y n)) Q.P
      have hm : A ∈ M := sep_mem_of_definable (by zfdef) hp
      have ha (n : Z) (hn : n ∈ Ω) := (mem_antichainsIn Q).mp
        (apply_mem_codomain ff (ZFSet.pair_mem_prod.mpr ⟨hy', hn⟩))
      have hcA : IsCountableIn M A := by
        refine hasInjectionIn_of_cover hw isCardinalIn_omega (fun _ h ↦ h) hm hw
          isCountableIn_omega (R := fun n p ↦ p ∈ apply F (ZFSet.pair y n)) (by zfdef)
          (fun p h ↦ (ZFSet.mem_sep.mp h).2) fun n hn ↦ ?_
        have nm := trans hw hn
        exact isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hm) (ha n hn).1
          (fun _ h ↦ (ZFSet.mem_sep.mp h).2) (cohenPoset_hasCCC H.sc.1 _ (ha n hn).1 (ha n hn).2)
      have hd := dom_mem (sUnion_mem hm)
      have hdc : IsCountableIn M (dom (ZFSet.sUnion A)) :=
        hasInjectionIn_dom_sUnion hw isCardinalIn_omega (fun _ h ↦ h) hm hcA fun p h ↦
          isCountableIn_of_isFiniteIn (dom_mem (trans hm h))
            ((mem_cohenPoset_P H.sc.1).mp (ZFSet.mem_sep.mp h).1).2.2.2
      let z₀ := ZFSet.pair Ω (∅ : Z)
      have h0 : z₀ ∈ C := ZFSet.pair_mem_prod.mpr ⟨H.sc.2.1, ZFSet.omega_zero⟩
      have h0m := trans hc h0
      have sub : insert z₀ (dom (ZFSet.sUnion A)) ⊆ C := by
        intro z hz
        rcases ZFSet.mem_insert_iff.mp hz with h | h
        · exact h ▸ h0
        obtain ⟨b, hb⟩ := mem_dom.mp h
        obtain ⟨p, hp, h⟩ := ZFSet.mem_sUnion.mp hb
        exact (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P H.sc.1).mp
          (ZFSet.mem_sep.mp hp).1).2.1 h)).1
      obtain ⟨d, dm, df, ds⟩ := hasSurjectionIn_of_hasInjectionIn (insert_mem h0m hd)
        hw (ZFSet.mem_insert _ _) (isCountableIn_insert h0m hd hdc)
      refine ⟨d, (mem_funsIn hw hc).mpr ⟨dm, isFunc_mono_right df sub⟩, ?_⟩
      intro n hn p hp z hz
      obtain ⟨b, hb⟩ := mem_dom.mp hz
      have hpa : p ∈ A := ZFSet.mem_sep.mpr ⟨(ha n hn).2.1 hp, n, hn, hp⟩
      obtain ⟨i, hi, he⟩ := ds z (ZFSet.mem_insert_iff.mpr (.inr (mem_dom.mpr ⟨b,
        ZFSet.mem_sUnion.mpr ⟨p, hpa, hb⟩⟩)))
      exact ⟨_, hi, apply_eq_of_mem (isFunction_of_isFunc df) he⟩
  exact ⟨_, (mem_funsIn hy (funsIn_mem hw hc)).mpr ⟨am, af⟩, av⟩

omit R in
private theorem tables {F a : Z} (hf : F ∈ M) (ha : a ∈ M) :
    ∃ A ∈ U, ∀ n ∈ Ω, ∀ k ∈ Ω, ∀ s ∈ finSubsetsIn M Ω, ∀ x ∈ A, ∀ y ∈ A,
      Match F a x n k s ↔ Match F a y n k s := by
  have hw : Ω ∈ M := omega_mem
  have h1 := zfNat_mem (M := M) 1
  have h2 := zfNat_mem (M := M) 2
  have ht := finSubsetsIn_mem hw
  let Q (d y : Z) := ∃ n ∈ Ω, ∃ k ∈ Ω, ∃ s ∈ finSubsetsIn M Ω,
    d = ZFSet.pair n (ZFSet.pair k s) ∧ Match F a y n k s
  obtain ⟨A, hA, h⟩ := same H (prod_mem hw (prod_mem hw ht))
    (isCountableIn_prod hw (prod_mem hw ht) isCountableIn_omega
      (isCountableIn_prod hw ht isCountableIn_omega isCountableIn_finSubsetsIn_omega))
    (R := Q) (by unfold Q Match; zfdef)
  refine ⟨A, hA, fun n hn k hk s hs x hx y hy ↦ ?_⟩
  have eq (z : Z) : Q (ZFSet.pair n (ZFSet.pair k s)) z ↔ Match F a z n k s := by
    refine ⟨?_, fun h ↦ ⟨n, hn, k, hk, s, hs, rfl, h⟩⟩
    rintro ⟨_, _, _, _, _, _, e, hm⟩
    obtain ⟨rfl, ep⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ep
    exact hm
  exact (eq x).symm.trans ((h _ (ZFSet.pair_mem_prod.mpr ⟨hn,
    ZFSet.pair_mem_prod.mpr ⟨hk, hs⟩⟩) _ hx _ hy).trans (eq y))

omit R in
private theorem matched (hg : IsGeneric (cohenPoset M K H.sc.1) G)
    {F a y n p : Z} (hp : p ∈ G) (hf : p ∈ apply F (ZFSet.pair y n))
    (hv : ∀ z ∈ dom p, ∃ i ∈ Ω, apply (apply a y) i = z) :
    ∃ k ∈ Ω, ∃ s ∈ finSubsetsIn M Ω, Match F a y n k s ∧
      ∀ i ∈ k, i ∈ s ↔ ZFSet.pair (apply (apply a y) i) (zfNat 1) ∈
        bits (cohenPoset M K H.sc.1) G := by
  classical
  obtain ⟨-, hs, -, hfin⟩ := (mem_cohenPoset_P H.sc.1).mp (hg.subset hp)
  choose f hm he using fun z : {z : Z // z ∈ dom p} ↦ hv _ z.property
  let : Finite {z : Z // z ∈ dom p} := hfin.finite
  obtain ⟨k, hk, hb⟩ := exists_omega_bound_finite (finite_range f) (forall_mem_range.mpr hm)
  let s := ZFSet.sep (fun i ↦ ZFSet.pair (apply (apply a y) i) (zfNat 1) ∈
    bits (cohenPoset M K H.sc.1) G) k
  have sm : s ∈ finSubsetsIn M Ω := (mem_finSubsetsIn_iff omega_mem).mpr
    ⟨fun _ hz ↦ isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sep.mp hz).1,
      (finite_of_mem_omega hk).subset (fun _ h ↦ (ZFSet.mem_sep.mp h).1)⟩
  have iff (i : Z) (hi : i ∈ k) : i ∈ s ↔ _ := ZFSet.mem_sep.trans (and_iff_right hi)
  refine ⟨_, hk, s, sm, ⟨p, hf, ?_⟩, iff⟩
  intro z hz
  obtain ⟨c, -, b, hb', rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  let t : {z : Z // z ∈ dom p} := ⟨c, mem_dom.mpr ⟨b, hz⟩⟩
  have hi := hb _ (mem_range_self t)
  refine ⟨_, hi, b, hb', congrArg (fun u ↦ ZFSet.pair u b) (he t).symm, ?_⟩
  rw [iff _ hi, he t]
  exact (test H hg hp hz).symm

private theorem read (hg : IsGeneric (cohenPoset M K H.sc.1) G)
    (hj : j ∈ M) (hi : IsInjection Y K j)
    {F f : Z} (hf : F ∈ funsIn M (ZFSet.prod Y Ω) (antichainsIn M (cohenPoset M K H.sc.1)))
    (hfn : ZFSet.IsFunc Y Ω f)
    (hv : ∀ z ∈ ZFSet.prod Y Ω, z ∈ f ↔ ∃ p ∈ apply F z, p ∈ G) :
    let g := bits (cohenPoset M K H.sc.1) G
    ∃ A ∈ U, ∃ u ∈ funsIn M Ω D, ∃ i ∈ K,
      (∀ n ∈ Ω, ∀ m ∈ Ω, apply u n ≠ apply u m →
        ∃ y ∈ Y, apply j y ∈ i ∧ apply (apply u n) y ≠ apply (apply u m) y) ∧
      ∀ x ∈ A, ∃ k ∈ Ω, ∀ y ∈ A, (∀ n ∈ k,
        Active g (apply u n) y ↔ Active g (apply u n) x) → apply f y = apply f x := by
  intro g
  have hy := ym H
  obtain ⟨a, ha, hav⟩ := names H hf
  obtain ⟨u, hu, A, hA, hsv⟩ := columns H R ha (rep_inhabited H hj hi R)
  obtain ⟨i, hi, hs⟩ := separated H R hi.1 hu
  obtain ⟨fm, ff⟩ := (mem_funsIn (prod_mem hy omega_mem) (antichainsIn_mem _)).mp hf
  obtain ⟨B, hB, htb⟩ := tables H fm ((mem_funsIn hy (funsIn_mem omega_mem (cm H))).mp ha).1
  refine ⟨_, H.u.inter_mem _ hA _ hB, u, hu, i, hi, hs, fun x hx ↦ ?_⟩
  obtain ⟨hxa, hxb⟩ := ZFSet.mem_inter.mp hx
  have hxy := (H.u.mem_subset_pKappaLambda H.sc.1 H.sc.1 hA).2 hxa
  have hn := apply_mem_codomain hfn hxy
  obtain ⟨p, hpf, hp⟩ := (hv _ (ZFSet.pair_mem_prod.mpr ⟨hxy, hn⟩)).mp
    (pair_apply_mem_of_isFunc hfn hxy)
  obtain ⟨k, hk, s, hsm, hm, hv'⟩ := matched H hg hp hpf (hav _ hxy _ hn _ hpf)
  refine ⟨k, hk, fun y hy hh ↦ ?_⟩
  obtain ⟨hya, hyb⟩ := ZFSet.mem_inter.mp hy
  have hyy := (H.u.mem_subset_pKappaLambda H.sc.1 H.sc.1 hA).2 hya
  obtain ⟨q, hq, hm⟩ := (htb _ hn k hk s hsm x hxb y hyb).mp hm
  have hqP := ((mem_antichainsIn _).mp (apply_mem_codomain ff
    (ZFSet.pair_mem_prod.mpr ⟨hyy, hn⟩))).2.1 hq
  refine apply_eq_of_mem (isFunction_of_isFunc hfn) ((hv _
    (ZFSet.pair_mem_prod.mpr ⟨hyy, hn⟩)).mpr ⟨q, hq, passes H hg hqP ?_⟩)
  intro z b hb
  obtain ⟨n, hn, c, -, he, hs⟩ := hm _ hb
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  refine Iff.trans ?_ ((hv' _ hn).symm.trans hs.symm)
  rcases hsv _ (isOrdinal_omega.isTransitive _ hk hn) with h | ⟨z, -, h⟩
  · rw [h y hya, h x hxa]
    exact hh n hn
  · rw [h y hya, h x hxa]

-- All the labels are drawn from the same ground set Vκ.
private theorem tags (hj : j ∈ M) (hi : IsInjection Y K j)
    {i d : Z} (hiK : i ∈ K) (hd : d ∈ D) :
    ∃ t ∈ vStageIn M K, ∀ z, z ∈ t ↔ ∃ y ∈ Y, apply j y ∈ i ∧ z = ZFSet.pair y (apply d y) := by
  have hiM := trans H.sc.1 hiK
  have hy := ym H
  let A := ZFSet.sep (fun y ↦ apply j y ∈ i) Y
  have ha : A ∈ M := sep_mem_of_definable (by zfdef) hy
  have hdf := ((mem_funsIn hy (cm H)).mp (R.sub hd)).2
  have hm := restrict_mem (trans R.mem hd) ha
  have sub : A ⊆ Y := ZFSet.sep_subset
  have he (z : Z) : z ∈ Forcing.restrict d A ↔
      ∃ y ∈ Y, apply j y ∈ i ∧ z = ZFSet.pair y (apply d y) := by
    rw [mem_restrict]
    constructor
    · rintro ⟨hz, y, hya, w, rfl⟩
      exact ⟨_, sub hya, (ZFSet.mem_sep.mp hya).2,
        congrArg (ZFSet.pair y) (apply_eq_of_mem (isFunction_of_isFunc hdf) hz).symm⟩
    · rintro ⟨y, hy, h, rfl⟩
      exact ⟨pair_apply_mem_of_isFunc hdf hy, y, ZFSet.mem_sep.mpr ⟨hy, h⟩, _, rfl⟩
  have small : HasInjectionIn M (Forcing.restrict d A) i := by
    have hdm := trans R.mem hd
    refine hasInjectionIn_of_selector hm hiM
      (P := fun z a ↦ ∃ y ∈ Y, z = ZFSet.pair y (apply d y) ∧ a = apply j y)
      (by zfdef) (fun z hz ↦ ?_) ?_
    · obtain ⟨y, hy, hi, he⟩ := (he z).mp hz
      exact ⟨_, hi, y, hy, he, rfl⟩
    · rintro _ _ _ _ _ _ ⟨y, hy, rfl, rfl⟩ ⟨w, hw, rfl, he⟩
      rw [hi.apply_inj hy hw he]
  refine ⟨_, mem_vStageIn_of_subset_and_small H.sc.1 H.sc.2.1 H.sc.2.2.1 hm ?_
    ⟨_, hiK, small⟩, he⟩
  intro z hz
  obtain ⟨y, h, _, rfl⟩ := (he z).mp hz
  have hval : apply d y ∈ vStageIn M K := by
    obtain ⟨a, ha, b, hb, eq⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hdf h)
    rw [eq]
    have inc (c : Z) (hc : c ∈ K) : c ∈ vStageIn M K :=
      (mem_vStageIn_iff H.sc.1 H.sc.2.2.1.1.1).mpr ⟨trans H.sc.1 hc, ZFSet.rank_lt_of_mem hc⟩
    exact pair_mem_vStageIn H.sc.1 H.sc.2.1 H.sc.2.2.1.1 (inc a ha)
      (inc b (H.sc.2.2.1.2.1 hb))
  exact pair_mem_vStageIn H.sc.1 H.sc.2.1 H.sc.2.2.1.1 (ym_sub H h) hval


omit R in
private theorem bound : HasInjectionIn M (funsIn M Ω K) K := by
  refine hasInjectionIn_funsIn_of_regular H.sc.1 H.sc.2.2.1 H.sc.2.1 fun i hi ↦ ?_
  obtain ⟨j, hj, h⟩ := exists_lt_hasInjectionIn_funsIn_of_isSupercompactIn H.sc H.sc.2.1 hi
  exact hasInjectionIn_trans (funsIn_mem omega_mem (trans H.sc.1 hi)) (trans H.sc.1 hj) H.sc.1 h
    (hasInjectionIn_of_subset (trans H.sc.1 hj) (H.sc.2.2.1.1.1.isTransitive _ hj))

omit H R

private theorem avoid_small (N : CTM.{0}) (h : World N.carrier K U)
    {G : Set Z} (hg : IsGeneric (cohenPoset N.carrier K h.sc.1) G) :
    let V := (N.extend (cohenPoset N.carrier K h.sc.1) hg).carrier
    let X := pKappaLambdaIn N.carrier K K
    ∀ B ∈ powersetIn V X, ¬ HasInjectionIn V X B → ∃ A ∈ U, ∀ x ∈ A, x ∉ B := by
  intro V X B hb hn
  have hm : N.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have hX := ym h
  have hk := h.sc.1
  obtain ⟨hbV, hs⟩ := (mem_powersetIn (hm hX)).mp hb
  obtain rfl | ⟨b, hbb⟩ := ZFSet.eq_empty_or_nonempty B
  · exact ⟨_, h.u.top_mem, fun x _ ↦ ZFSet.notMem_empty x⟩
  obtain ⟨i, hi, hinj⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn (hm hk)
    h.sc.2.2.1.1.1 hbV (fun he ↦ hn (hasInjectionIn_trans (hm hX) (hm hk) hbV
      ((yk h).mono hm) he))
  have hiM := trans hk hi
  obtain ⟨f, hf, hfn, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hbV (hm hiM) hbb hinj
  obtain ⟨F, hF, hfn', hd, hc, hh⟩ := ccc_countable_approx N _
    (cohenPoset_hasCCC hk) hg hiM hX hf (isFunc_mono_right hfn hs)
  have hr := ran_mem hF
  have mem (z : Z) (hz : z ∈ ran F) : z ⊆ X ∧ IsCountableIn N.carrier z := by
    obtain ⟨x, hx, rfl⟩ := (mem_ran_iff hfn').mp hz
    exact hc x (hd ▸ hx)
  obtain ⟨a, ha, he⟩ := hasInjectionIn_sUnion_lt_of_regular hk h.sc.2.2.1 h.sc.2.1 hr
    ⟨i, hi, hd ▸ hasInjectionIn_ran_dom hF hfn'⟩ (fun z hz ↦ ⟨_, h.sc.2.1, (mem z hz).2⟩)
  have sub : ZFSet.sUnion (ran F) ⊆ X := by
    intro z hz
    obtain ⟨s, hs, h⟩ := ZFSet.mem_sUnion.mp hz
    exact (mem _ hs).1 h
  have hno : ZFSet.sUnion (ran F) ∉ U := fun hU ↦
    h.sc.2.2.1.1.2 a ha (hasInjectionIn_trans hk (sUnion_mem hr) (trans hk ha) (full h hU) he)
  refine ⟨_, (h.u.sdiff_mem_iff hk hk (sUnion_mem hr) sub).mpr hno, fun x hx hb ↦ ?_⟩
  obtain ⟨z, hz, hzx⟩ := hfs x hb
  exact (ZFSet.mem_sdiff.mp hx).2 (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr
    ⟨z, pair_apply_mem hfn' (hd.symm ▸ hz)⟩,
    (apply_eq_of_mem (isFunction_of_isFunc hfn) hzx) ▸ hh _ hz⟩)

private theorem model (N : CTM.{0}) (h : IsSupercompactIn N.carrier K) :
    ∃ V : CTM.{0}, Internal V.carrier := by
  obtain ⟨U, hu, u⟩ := h.2.2.2 K h.1 h.2.2.1.1.1 (fun _ h ↦ h)
  have w : World N.carrier K U := ⟨h, u⟩
  let X := pKappaLambdaIn N.carrier K K
  let Q := cohenPoset N.carrier K h.1
  obtain ⟨D, r⟩ := exists_reps w
  obtain ⟨j, hj, hi⟩ := yk w
  obtain ⟨G, hg, -⟩ := exists_generic N Q Q.one_mem_P
  let V := (N.extend Q hg).carrier
  have hm : N.carrier ⊆ V := subset_genericExtension Q hg.one_mem
  have hx := ym w
  have hcc := cohenPoset_hasCCC h.1
  have hκ := h.2.2.1
  have hR := ch_ccc_powerset_omega_bound N Q hcc h.1 hκ.2.1 (bound w)
    (hasInjectionIn_cohenPoset_card h.1 hκ.1 hκ.2.1) hg
  refine ⟨N.extend Q hg, X, hm hx, K, hm h.1, U, hm hu, D, hm r.mem, bits Q G,
    sUnion_mem (genericSet_mem_genericExtension Q hg.toIsFilter), _, hm (vStageIn_mem h.1),
    j, hm hj, hκ.1.1, hi.1, cohenPoset_hasInjectionIn_powersetIn_omega N h.1 hg,
    hasInjectionIn_trans (powersetIn_mem omega_mem) (hm h.1) (hm hx) hR
      ((full w u.top_mem).mono hm),
    (yk w).mono hm, (hasInjectionIn_vStageIn_kappa_of_isSupercompactIn h).mono hm,
    u.top_mem, fun _ ha ↦ (u.mem_subset_pKappaLambda h.1 h.1 ha).2,
    fun _ ha _ hb ↦ ⟨_, u.inter_mem _ ha _ hb, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1,
      fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩, avoid_small N w hg, ?_, ?_, ?_⟩
  · intro i hi' d hd
    obtain ⟨t, ht, hv⟩ := tags w r hj hi hi' hd
    exact ⟨_, ht, fun z _ ↦ hv z⟩
  · intro A ha s hs t ht hsf htf hdis
    exact independent w r hg ha (finSubset_mem_ground r.mem hs hsf.1
      ((isFiniteIn_iff_exists_hasInjectionIn_omega hs).mpr hsf.2))
      (finSubset_mem_ground r.mem ht htf.1
        ((isFiniteIn_iff_exists_hasInjectionIn_omega ht).mpr htf.2)) hdis
  · intro f hf
    obtain ⟨⟨τ, ht, hn, rfl⟩, hfn⟩ := (mem_funsIn (hm hx) omega_mem).mp hf
    obtain ⟨F, hF, -, hv⟩ := ccc_nice_antichain_map N Q (prod_mem hx omega_mem) ht hn
    obtain ⟨A, ha, v, hv, H⟩ := read w r hg hj hi hF hfn (fun z hz ↦ hv z hz G hg)
    obtain ⟨vm, vf⟩ := (mem_funsIn omega_mem r.mem).mp hv
    exact ⟨A, ha, v, (mem_funsIn omega_mem (hm r.mem)).mpr ⟨hm vm, vf⟩, H⟩

end Ground

/-- Adding κ Cohen reals over a ground model carrying a supercompact κ realizes
the filter and the reading of integer-valued functions. -/
public noncomputable def consistent : ConsistentRelativeToSupercompact Hypothesis := by
  apply Classical.choice
  obtain ⟨φ, hs, hφ⟩ := sentence
  refine ⟨φ, hs, hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _), ?_⟩
  intro M κ h
  obtain ⟨N, hn⟩ := Ground.model M h
  exact ⟨N, (hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _)).mpr hn⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp2999
