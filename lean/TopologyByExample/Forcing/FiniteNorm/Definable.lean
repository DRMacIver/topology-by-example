/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Norm
public import TopologyByExample.Forcing.FilterMiller.Calculus
import TopologyByExample.Forcing.CreatureQSet.Primitive
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Data.Finset.Powerset

/-!
# Goodness is arithmetical

If the members of a good set of finite sets are replaced by nonempty subsets, then the new set is
good. The norm of a finite family can be tested on colourings coded by finite sets. So goodness of
sets of finite sets is definable over every transitive model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open CreatureQSet TransitiveModel FilterMiller

/-! ### Shrinking the members -/

section Shrink

variable {m b : ℕ} {N : Finset (Finset ℕ)} {Z Z' : Set (Finset ℕ)}

/-- If the members of a family are replaced by subsets, then the norm does not decrease. -/
theorem Nor.image {y : Finset ℕ → Finset ℕ} (h : Nor m b N) (hy : ∀ z ∈ N, y z ⊆ z) :
    Nor m b (N.image y) := by
  induction m generalizing N with
  | zero => exact Finset.Nonempty.image h y
  | succ m ih =>
    intro c p f hc hp hf
    obtain ⟨K, hK, h, ⟨a, ha⟩, ⟨a', ha'⟩, hv⟩ := h c (fun z ↦ p (y z)) (fun j z ↦ f j (y z)) hc
      (fun _ ↦ hp _) fun _ _ ↦ hf _ _
    refine ⟨K.image y, Finset.image_subset_image hK, ih h fun z hz ↦ hy z (hK hz), ⟨a, ?_⟩,
      ⟨a', ?_⟩, fun j hj ↦ ?_⟩
    · intro z hz x hx
      obtain ⟨z, hzK, rfl⟩ := Finset.mem_image.mp hz
      exact ha z hzK x (hy z (hK hzK) hx)
    · intro z hz
      obtain ⟨z, hzK, rfl⟩ := Finset.mem_image.mp hz
      exact ha' z hzK
    · rw [Finset.image_image]
      exact hv j hj

/-- A set of nonempty finite sets refined by a good set is good. -/
theorem Good.of_refine (h : Good Z') (hZ : Refine Z' Z) (hne : ∀ z ∈ Z, z.Nonempty) : Good Z := by
  classical
  intro m b₀
  obtain ⟨b, hb, N, hN, hN', h⟩ := h m b₀
  choose! y hy hyz using hZ
  refine ⟨b, hb, N.image y, fun z hz ↦ ?_, fun z hz ↦ ?_, h.image fun z hz ↦ hyz z (hN z hz)⟩
  · obtain ⟨z, hzK, rfl⟩ := Finset.mem_image.mp hz
    exact hy z (hN z hzK)
  · obtain ⟨z, hzK, rfl⟩ := Finset.mem_image.mp hz
    exact ⟨hne _ (hy z (hN z hzK)), fun x hx ↦ (hN' z hzK).2 x (hyz z (hN z hzK) hx)⟩

/-- The members of a good set beyond a bound form a good set. -/
theorem Good.tail (h : Good Z) (w : ℕ) : Good {z ∈ Z | ∀ a ∈ z, w ≤ a} := fun m b₀ ↦ by
  obtain ⟨b, hb, N, hN, hN', h⟩ := h m (max b₀ w)
  exact ⟨b, (le_max_left _ _).trans hb, N, fun z hz ↦ ⟨hN z hz, fun a ha ↦
    ((le_max_right _ _).trans hb).trans ((hN' z hz).2 a ha)⟩, hN', h⟩

/-- Members with a property not shared by a good set of members can be avoided. -/
theorem Good.diff {F : Set (Finset ℕ)} (h : Good Z) (hF : ¬ Good {z ∈ Z | z ∈ F}) :
    Good {z ∈ Z | z ∉ F} :=
  (Good.or (h.mono fun z hz ↦ by
    by_cases hzF : z ∈ F
    exacts [.inr ⟨hz, hzF⟩, .inl ⟨hz, hzF⟩])).resolve_right hF

end Shrink

/-! ### Colourings coded by finite sets -/

/-- The function coded by a finite set. -/
def fn (w : Finset ℕ) (x : ℕ) : ℕ :=
  FilterMiller.code ((Finset.range (w.sup id + 1)).filter fun v ↦ Nat.pair x v ∈ w)

/-- Every function agrees on a finite set with a coded function, which vanishes elsewhere. -/
theorem exists_fn (U : Finset ℕ) (c : ℕ → ℕ) :
    ∃ w, (∀ x ∈ U, fn w x = c x) ∧ ∀ x ∉ U, fn w x = 0 := by
  classical
  let w := U.biUnion fun x ↦ (fs (c x)).image (Nat.pair x)
  have hw {x v : ℕ} : Nat.pair x v ∈ w ↔ x ∈ U ∧ v ∈ fs (c x) := by
    simp only [w, Finset.mem_biUnion, Finset.mem_image, Nat.pair_eq_pair]
    constructor
    · rintro ⟨x', hx, v', hv, rfl, rfl⟩
      exact ⟨hx, hv⟩
    · exact fun ⟨hx, hv⟩ ↦ ⟨x, hx, v, hv, rfl, rfl⟩
  refine ⟨w, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · rw [← code_fs (c x), fn]
    congr 1
    ext v
    rw [Finset.mem_filter, Finset.mem_range, hw]
    refine ⟨fun h ↦ h.2.2, fun h ↦ ⟨Nat.lt_succ_of_le ((Nat.right_le_pair x v).trans
      (Finset.le_sup (f := id) (hw.mpr ⟨hx, h⟩))), hx, h⟩⟩
  · rw [fn, Finset.filter_false_of_mem fun v _ h ↦ hx (hw.mp h).1]
    rfl

/-- The family of the finite sets with codes in `F`. -/
def fam (F : Finset ℕ) : Finset (Finset ℕ) := F.image fs

/-- Membership in the family given by a set of codes. -/
@[simp] theorem mem_fam {F : Finset ℕ} {z : Finset ℕ} : z ∈ fam F ↔ FilterMiller.code z ∈ F := by
  rw [fam, Finset.mem_image]
  exact ⟨fun ⟨n, hn, h⟩ ↦ by rwa [← h, code_fs], fun h ↦ ⟨_, h, fs_code z⟩⟩

/-- Every finite family is given by a set of codes. -/
theorem exists_fam (N : Finset (Finset ℕ)) : ∃ F, fam F = N :=
  ⟨N.image FilterMiller.code, by ext z; simp only [mem_fam, Finset.mem_image]; exact
    ⟨fun ⟨z', h, he⟩ ↦ code_inj he ▸ h, fun h ↦ ⟨z, h, rfl⟩⟩⟩

/-- The set `F'` answers the test given by three finite sets, for places below `J`. -/
def Answers (m b : ℕ) (w₁ w₂ w₃ : Finset ℕ) (J : ℕ) (F' : Finset ℕ) : Prop :=
  (∃ a, ∀ z ∈ F', ∀ x ∈ fs z, fn w₁ x = a) ∧ (∃ a, ∀ z ∈ F', fn w₂ z = a) ∧
    ∀ j < J, b ≤ j → ∃ A : Finset ℕ, (∀ z ∈ F', fn w₃ (Nat.pair j z) ∈ A) ∧
      A.card ^ (m + 1) ≤ Num.P j

/-- The three finite sets give colourings with few colours. -/
def IsTest (m b : ℕ) (w₁ w₂ w₃ : Finset ℕ) : Prop :=
  (∀ x, fn w₁ x < base m b) ∧ (∀ x, fn w₂ x < base m b) ∧
    ∀ j z, fn w₃ (Nat.pair j z) < tower m (Num.k j)

/-- The norm can be tested on coded colourings. -/
theorem nor_succ_iff {m b : ℕ} {F : Finset ℕ} : Nor (m + 1) b (fam F) ↔
    ∀ w₁ w₂ w₃ : Finset ℕ, IsTest m b w₁ w₂ w₃ → ∀ J, ∃ F' ⊆ F, Nor m b (fam F') ∧
      Answers m b w₁ w₂ w₃ J F' := by
  classical
  constructor
  · intro h w₁ w₂ w₃ ⟨h₁, h₂, h₃⟩ J
    obtain ⟨K, hK, hN, ⟨a, ha⟩, ⟨a', ha'⟩, hv⟩ := h (fn w₁) (fun z ↦ fn w₂ (FilterMiller.code z))
      (fun j z ↦ fn w₃ (Nat.pair j (FilterMiller.code z))) h₁ (fun _ ↦ h₂ _) fun _ _ ↦ h₃ _ _
    obtain ⟨F', rfl⟩ := exists_fam K
    refine ⟨F', fun n hn ↦ ?_, hN, ⟨a, fun z hz ↦ ha (fs z) (by simpa using hz)⟩,
      ⟨a', fun z hz ↦ by simpa using ha' (fs z) (by simpa using hz)⟩, fun j _ hj ↦
      ⟨_, fun z hz ↦ ?_, hv j hj⟩⟩
    · have := hK (show fs n ∈ fam F' by simpa using hn)
      simpa using this
    · exact Finset.mem_image.mpr ⟨fs z, by simpa using hz, by simp⟩
  · intro h c p f hc hp hf
    let U := F.biUnion fs
    obtain ⟨w₁, h₁, h₁'⟩ := exists_fn U c
    obtain ⟨w₂, h₂, h₂'⟩ := exists_fn F fun n ↦ p (fs n)
    have hpos : 0 < base m b := (Nat.zero_le _).trans_lt (lt_base m b)
    have hJ (J : ℕ) : ∃ F' ⊆ F, Nor m b (fam F') ∧ (∃ a, ∀ z ∈ F', ∀ x ∈ fs z, c x = a) ∧
        (∃ a, ∀ z ∈ F', p (fs z) = a) ∧ ∀ j < J, b ≤ j →
          ((fam F').image (f j)).card ^ (m + 1) ≤ Num.P j := by
      obtain ⟨w₃, h₃, h₃'⟩ := exists_fn ((Finset.range J ×ˢ F).image fun q ↦ Nat.pair q.1 q.2)
        fun n ↦ f n.unpair.1 (fs n.unpair.2)
      have ht : IsTest m b w₁ w₂ w₃ := by
        refine ⟨fun x ↦ ?_, fun x ↦ ?_, fun j z ↦ ?_⟩
        · by_cases hx : x ∈ U
          exacts [(h₁ x hx).symm ▸ hc x, (h₁' x hx).symm ▸ hpos]
        · by_cases hx : x ∈ F
          exacts [(h₂ x hx).symm ▸ hp _, (h₂' x hx).symm ▸ hpos]
        · by_cases hx : Nat.pair j z ∈ (Finset.range J ×ˢ F).image fun q ↦ Nat.pair q.1 q.2
          · rw [h₃ _ hx, Nat.unpair_pair]
            exact hf _ _
          · rw [h₃' _ hx]
            exact (Num.k_pos j).trans_le (le_tower m _)
      obtain ⟨F', hF', hN, ⟨a, ha⟩, ⟨a', ha'⟩, hv⟩ := h w₁ w₂ w₃ ht J
      refine ⟨F', hF', hN, ⟨a, fun z hz x hx ↦ ?_⟩, ⟨a', fun z hz ↦ ?_⟩, fun j hj hbj ↦ ?_⟩
      · rw [← h₁ x (Finset.mem_biUnion.mpr ⟨z, hF' hz, hx⟩)]
        exact ha z hz x hx
      · rw [← ha' z hz, h₂ z (hF' hz)]
      · obtain ⟨A, hA, hAc⟩ := hv j hj hbj
        refine (Nat.pow_le_pow_left (Finset.card_le_card fun v hv ↦ ?_) _).trans hAc
        obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp hv
        have hz' := mem_fam.mp hz
        have := hA _ hz'
        rwa [h₃ _ (Finset.mem_image.mpr ⟨(j, FilterMiller.code z), Finset.mem_product.mpr
          ⟨Finset.mem_range.mpr hj, hF' hz'⟩, rfl⟩), Nat.unpair_pair, fs_code] at this
    -- one subset works for infinitely many bounds
    obtain ⟨F', hF', hinf⟩ : ∃ F' ⊆ F, ∀ J₀, ∃ J ≥ J₀, Nor m b (fam F') ∧
        (∃ a, ∀ z ∈ F', ∀ x ∈ fs z, c x = a) ∧ (∃ a, ∀ z ∈ F', p (fs z) = a) ∧
          ∀ j < J, b ≤ j → ((fam F').image (f j)).card ^ (m + 1) ≤ Num.P j := by
      by_contra! hne
      choose! J₀ hJ₀ using hne
      obtain ⟨F', hF', hN, h1, h2, h3⟩ := hJ (F.powerset.sup J₀)
      obtain ⟨j, hj, hbj, hlt⟩ := hJ₀ F' hF' _ (Finset.le_sup (Finset.mem_powerset.mpr hF')) hN h1
        h2
      exact absurd (h3 j hj hbj) (not_le.mpr hlt)
    obtain ⟨-, -, hN, ⟨a, ha⟩, ⟨a', ha'⟩, -⟩ := hinf 0
    refine ⟨fam F', fun z hz ↦ mem_fam.mpr (hF' (mem_fam.mp hz)), hN, ⟨a, fun z hz x hx ↦ ?_⟩,
      ⟨a', fun z hz ↦ ?_⟩, fun j hj ↦ ?_⟩
    · exact ha _ (mem_fam.mp hz) x (by simpa using hx)
    · simpa using ha' _ (mem_fam.mp hz)
    · obtain ⟨J, hJ, -, -, -, h⟩ := hinf (j + 1)
      exact h j (by omega) hj

/-! ### Definability -/

section Definable

variable {N : Set ZFSet.{u}} [TransitiveModel N] {t s : (ℕ → ZFSet.{u}) → ℕ}
  {f g h : (ℕ → ZFSet.{u}) → Finset ℕ}

/-- Primitive recursive functions of definable numbers are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.primrec {F : ℕ → ℕ}
    (hF : Nat.Primrec F) (ht : Term N t) : Term N (fun ρ ↦ F (t ρ)) := by
  obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := N) hF
  have hm := hφ.mem
  have h1 : DefinablePred N (fun ρ ↦ ∃ x ∈ (ZFSet.omega : ZFSet.{u}),
      ∃ y ∈ (ZFSet.omega : ZFSet.{u}), de ℕ x = de ℕ (ρ 1) ∧ de ℕ y = de ℕ (ρ 0) ∧
        ZFSet.pair x y ∈ φ) := by
    have h2 : DefinablePred N (fun ρ ↦ de ℕ (ρ 1) = de ℕ (ρ 3)) :=
      (Term.ofDef (.var 1)).eq (.ofDef (.var 3))
    have h3 : DefinablePred N (fun ρ ↦ de ℕ (ρ 0) = de ℕ (ρ 2)) :=
      (Term.ofDef (.var 0)).eq (.ofDef (.var 2))
    zfdef [h2, h3]
  refine Term.app1 (F := F) (h1.of_iff fun ρ _ ↦ ?_) ht
  have hd (n : ℕ) : de ℕ (zfNat.{u} n) = n := nt_zfNat n
  constructor
  · rintro ⟨x, hx, y, hy, h1, h2, h3⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hx
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hy
    rw [← h1, ← h2, hd, hd]
    exact (Width.pair_iff hφ).mp h3
  · exact fun h ↦ ⟨_, zfNat_mem_omega _, _, zfNat_mem_omega _, hd _, hd _,
      (Width.pair_iff hφ).mpr h⟩

/-- Iterated exponentials are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.tower (ht : Term N t) (hs : Term N s) :
    Term N (fun ρ ↦ tower (t ρ) (s ρ)) :=
  Term.natRec (s := fun _ q _ ↦ 2 ^ q) hs (.pow (.const 2) (.ofDef (.var 1))) ht

/-- The logarithms of the numbers of points are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.numK (ht : Term N t) :
    Term N (fun ρ ↦ Num.k (t ρ)) := by
  have h : DefinablePred N (fun ρ ↦ 2 ^ de ℕ (ρ 0) = Num.P (t fun n ↦ ρ (n + 1))) :=
    Term.eq (.pow (.const 2) (.ofDef (.var 0))) (.primrec Num.primrec_P ht.shift)
  exact h.of_iff fun ρ _ ↦ ⟨fun h ↦ Nat.pow_right_injective le_rfl h, fun h ↦ h ▸ rfl⟩

/-- The logarithms of the numbers of points at the previous places are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.numPrev (ht : Term N t) :
    Term N (fun ρ ↦ Num.prev (t ρ)) := by
  have h : DefinablePred N (fun ρ ↦ (t (fun n ↦ ρ (n + 1)) = 0 ∧ de ℕ (ρ 0) = 0) ∨
      ∃ i, t (fun n ↦ ρ (n + 1)) = i + 1 ∧ de ℕ (ρ 0) = Num.k i) := by
    have := ht.shift
    rdef [ht, Term.numK]
  refine h.of_iff fun ρ _ ↦ ?_
  change _ ↔ de ℕ (ρ 0) = Num.prev (t fun n ↦ ρ (n + 1))
  cases t fun n ↦ ρ (n + 1) with
  | zero => simp [Num.prev]
  | succ i => simp [Num.prev]

/-- The numbers of colours are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.base (ht : Term N t) (hs : Term N s) :
    Term N (fun ρ ↦ base (t ρ) (s ρ)) :=
  .tower ht (.succ (.add (.numPrev hs) hs))

/-- The values of coded functions are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.fn (hf : Term N f) (ht : Term N t) :
    Term N (fun ρ ↦ fn (f ρ) (t ρ)) := by
  refine .code (.finset ?_)
  have h : DefinablePred N (fun ρ ↦
      Nat.pair (t fun n ↦ ρ (n + 1)) (de ℕ (ρ 0)) ∈ f (fun n ↦ ρ (n + 1))) := by
    rdef [Term.natPair, hf, ht]
  refine h.of_iff fun ρ _ ↦ ?_
  rw [Finset.mem_filter, Finset.mem_range]
  exact ⟨fun h ↦ ⟨Nat.lt_succ_of_le ((Nat.right_le_pair _ _).trans (Finset.le_sup (f := id) h)), h⟩,
    fun h ↦ h.2⟩

/-- Sizes of finite sets are definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.finCard (hf : Term N f) :
    Term N (fun ρ ↦ (f ρ).card) := by
  classical
  have h1 := Term.natRec (N := N) (β := ℕ) (b := fun _ ↦ 0)
    (s := fun k v ρ ↦ if k ∈ f ρ then v + 1 else v) (.const 0)
    (.ite (Term.finMem (.ofDef (.var 0)) hf.shift.shift) (.succ (.ofDef (.var 1)))
      (.ofDef (.var 1)))
    (.enc hf)
  convert h1 using 2 with ρ
  have key (n : ℕ) : Nat.rec (motive := fun _ ↦ ℕ) 0
      (fun k v ↦ if k ∈ f ρ then v + 1 else v) n = ((Finset.range n).filter (· ∈ f ρ)).card := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Finset.range_add_one, Finset.filter_insert]
      simp only [ih]
      split_ifs
      · rw [Finset.card_insert_of_notMem (by simp)]
      · rfl
  rw [key]
  congr 1
  ext n
  rw [Finset.mem_filter, Finset.mem_range]
  exact ⟨fun h ↦ ⟨Nat.lt_two_pow_self.trans_le (by
    have := code_mono (Finset.singleton_subset_iff.mpr h)
    rw [FilterMiller.code, Finset.sum_singleton] at this
    exact this), h⟩, fun h ↦ h.2⟩

private theorem def_answers (ht : Term N t) (hs : Term N s) (hf : Term N f) (hg : Term N g)
    (hh : Term N h) {J : (ℕ → ZFSet.{u}) → ℕ} (hJ : Term N J) {F : (ℕ → ZFSet.{u}) → Finset ℕ}
    (hF : Term N F) :
    DefinablePred N (fun ρ ↦ Answers (t ρ) (s ρ) (f ρ) (g ρ) (h ρ) (J ρ) (F ρ)) := by
  unfold Answers
  rdef [ht, hs, hf, hg, hh, hJ, hF, Term.fn, Term.finCard, Term.natPair,
    Term.primrec Num.primrec_P]

private theorem def_isTest (ht : Term N t) (hs : Term N s) (hf : Term N f) (hg : Term N g)
    (hh : Term N h) : DefinablePred N (fun ρ ↦ IsTest (t ρ) (s ρ) (f ρ) (g ρ) (h ρ)) := by
  unfold IsTest
  rdef [ht, hs, hf, hg, hh, Term.fn, Term.base, Term.tower, Term.numK, Term.natPair]

/-- The codes of the sets of codes of subfamilies of `F` with the norm `m`. -/
private noncomputable def good (b : ℕ) (F : Finset ℕ) (m : ℕ) : Finset ℕ := by
  classical
  exact (F.powerset.image FilterMiller.code).filter fun n ↦ Nor m b (fam (fs n))

private theorem mem_good {b m n : ℕ} {F : Finset ℕ} :
    n ∈ good b F m ↔ fs n ⊆ F ∧ Nor m b (fam (fs n)) := by
  classical
  rw [good, Finset.mem_filter, Finset.mem_image]
  refine and_congr_left fun _ ↦ ⟨?_, fun h ↦ ⟨_, Finset.mem_powerset.mpr h, code_fs n⟩⟩
  rintro ⟨K, hK, rfl⟩
  rw [fs_code]
  exact Finset.mem_powerset.mp hK

/-- One step of the recursion for the norm. -/
private noncomputable def next (b : ℕ) (F : Finset ℕ) (m : ℕ) (G : Finset ℕ) : Finset ℕ := by
  classical
  exact (F.powerset.image FilterMiller.code).filter fun n ↦ ∀ w₁ w₂ w₃ : Finset ℕ,
    IsTest m b w₁ w₂ w₃ → ∀ J, ∃ F' : Finset ℕ, F' ⊆ fs n ∧ FilterMiller.code F' ∈ G ∧
      Answers m b w₁ w₂ w₃ J F'

private theorem mem_next {b m n : ℕ} {F G : Finset ℕ} : n ∈ next b F m G ↔ fs n ⊆ F ∧
    ∀ w₁ w₂ w₃ : Finset ℕ, IsTest m b w₁ w₂ w₃ → ∀ J, ∃ F' : Finset ℕ, F' ⊆ fs n ∧
      FilterMiller.code F' ∈ G ∧
      Answers m b w₁ w₂ w₃ J F' := by
  classical
  rw [next, Finset.mem_filter, Finset.mem_image]
  refine and_congr_left fun _ ↦ ⟨?_, fun h ↦ ⟨_, Finset.mem_powerset.mpr h, code_fs n⟩⟩
  rintro ⟨K, hK, rfl⟩
  rw [fs_code]
  exact Finset.mem_powerset.mp hK

private theorem good_eq (b : ℕ) (F : Finset ℕ) (m : ℕ) : good b F m =
    Nat.rec (motive := fun _ ↦ Finset ℕ) (good b F 0) (fun m G ↦ next b F m G) m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    simp only [← ih]
    ext n
    rw [mem_good, mem_next, nor_succ_iff]
    refine and_congr_right fun hn ↦ forall₅_congr fun w₁ w₂ w₃ _ J ↦ exists_congr fun F' ↦
      and_congr_right fun hF' ↦ ?_
    rw [mem_good, fs_code, and_iff_right (hF'.trans hn)]

/-- The norm is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.Term.nor (ht : Term N t) (hs : Term N s)
    (hf : Term N f) : DefinablePred N (fun ρ ↦ Nor (t ρ) (s ρ) (fam (f ρ))) := by
  have h0 : Term N (fun ρ ↦ good (s ρ) (f ρ) 0) := by
    refine .finset ?_
    have h : DefinablePred N (fun ρ ↦ fs (de ℕ (ρ 0)) ⊆ f (fun n ↦ ρ (n + 1)) ∧
        (fs (de ℕ (ρ 0))).Nonempty) := by rdef [hf]
    refine h.of_iff fun ρ _ ↦ ?_
    rw [mem_good]
    exact and_congr_right fun _ ↦ Finset.image_nonempty.symm
  have h1 : Term N (fun ρ ↦ next (s fun n ↦ ρ (n + 2)) (f fun n ↦ ρ (n + 2)) (de ℕ (ρ 0))
      (de (Finset ℕ) (ρ 1))) := by
    refine .finset ?_
    simp only [mem_next]
    rdef [hs, hf, def_isTest, def_answers]
  have h2 : Term N (fun ρ ↦ good (s ρ) (f ρ) (t ρ)) := by
    simp only [good_eq _ _ (t _)]
    exact Term.natRec (s := fun m G ρ ↦ next (s ρ) (f ρ) m G) h0 h1 ht
  have h3 : DefinablePred N (fun ρ ↦ FilterMiller.code (f ρ) ∈ good (s ρ) (f ρ) (t ρ)) := by
    rdef [hf, h2]
  refine h3.of_iff fun ρ _ ↦ ?_
  rw [mem_good, fs_code, and_iff_right subset_rfl]

/-- Goodness in terms of codes. -/
theorem good_iff {Z : Set (Finset ℕ)} : Good Z ↔ ∀ m b₀, ∃ b, b₀ ≤ b ∧ ∃ F : Finset ℕ,
    (∀ n ∈ F, fs n ∈ Z ∧ (fs n).Nonempty ∧ ∀ x ∈ fs n, b ≤ x) ∧ Nor m b (fam F) := by
  refine forall₂_congr fun m b₀ ↦ exists_congr fun b ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨K, h1, h2, h3⟩
    obtain ⟨F, rfl⟩ := exists_fam K
    refine ⟨F, fun n hn ↦ ?_, h3⟩
    have hn : fs n ∈ fam F := by simpa using hn
    exact ⟨h1 _ hn, h2 _ hn⟩
  · rintro ⟨F, h1, h3⟩
    refine ⟨fam F, fun z hz ↦ ?_, fun z hz ↦ ?_, h3⟩
    · simpa using (h1 _ (mem_fam.mp hz)).1
    · simpa using (h1 _ (mem_fam.mp hz)).2

/-- Goodness is definable. -/
theorem _root_.TopologyByExample.Forcing.FilterMiller.STerm.good
    {Z : (ℕ → ZFSet.{u}) → Set (Finset ℕ)} (h : STerm N Z) :
    DefinablePred N (fun ρ ↦ FiniteNorm.Good (Z ρ)) := by
  simp only [good_iff]
  rdef [h, Term.nor]

end Definable

end TopologyByExample.Forcing.FiniteNorm
