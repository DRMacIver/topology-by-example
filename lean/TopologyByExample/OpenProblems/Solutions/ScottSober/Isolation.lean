/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0221.Scott
public import Mathlib.Order.Zorn
public import Mathlib.Order.PartialSups

/-!
# A countable family of directed sets detecting Scott openness

A complete lattice `K` is *meet-continuous* if `x ⊓ sSup D` is the supremum of the meets
`x ⊓ d`, `d ∈ D`, for every nonempty directed set `D`. For a countable meet-continuous complete
lattice we prove, following Xu and Ji (*Every countable meet-continuous lattice is Scott sober*,
arXiv:2609.19612, preprint, Section 3), that an upper set is Scott open as soon as it passes
the tests `testSet t d = { x ⊔ d | t ⊓ d ≤ x < t }` for the pairs `(t, d)` for which the punctured
interval `[t ⊓ d, t)` is nonempty, directed and has supremum `t` (their Proposition 3.3; their
condition `t ≰ d` is replaced by the equivalent nonemptiness of `[t ⊓ d, t)`). Since `K × K` is
countable, this is a countable family of directed sets.

The steps are Xu–Ji's Lemma 2.1 (a countable ideal has a cofinal increasing sequence, here
`exists_cofinal_seq`), Lemma 3.1 (isolation of a point of a set by a single meet coordinate,
`exists_isolated`), Lemma 3.2 (a directed punctured interval inside a nonprincipal ideal,
`exists_punctured`) and Proposition 3.3 (`scottOpen_of_tests`). In the proof of Lemma 3.1 the
principal ideal `↓r` is enumerated as `n ↦ e n ⊓ r` for a surjection `e : ℕ → K`.

The arXiv version (v1) of Xu–Ji, an unrefereed preprint, was read directly; the Lean proofs
follow their arguments, with the departures noted above and in the docstrings.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.ScottSober

/-- A complete lattice is *meet-continuous* if binary meets distribute over nonempty directed
suprema. -/
def MeetContinuous (K : Type) [CompleteLattice K] : Prop :=
  ∀ (x : K) (D : Set K), D.Nonempty → DirectedOn (· ≤ ·) D → x ⊓ sSup D ≤ ⨆ d ∈ D, x ⊓ d

variable {K : Type} [CompleteLattice K]

/-- Meet-continuity for increasing sequences. -/
theorem MeetContinuous.inf_iSup (hK : MeetContinuous K) (x : K) {p : ℕ → K} (hp : Monotone p) :
    x ⊓ ⨆ n, p n = ⨆ n, x ⊓ p n := by
  apply le_antisymm
  · rw [← sSup_range]
    refine (hK x _ (range_nonempty p) (directedOn_range.2 hp.directed_le)).trans ?_
    exact iSup₂_le fun d ⟨n, hn⟩ ↦ hn ▸ le_iSup (fun n ↦ x ⊓ p n) n
  · exact iSup_le fun n ↦ inf_le_inf_left _ (le_iSup p n)

/-- A Scott-open set: an upper set inaccessible by suprema of nonempty directed sets. -/
def ScottOpen (U : Set K) : Prop :=
  IsUpperSet U ∧ ∀ D : Set K, D.Nonempty → DirectedOn (· ≤ ·) D → sSup D ∈ U → (D ∩ U).Nonempty

/-- An ideal: a nonempty directed lower set. -/
def IsIdl (J : Set K) : Prop := J.Nonempty ∧ IsLowerSet J ∧ DirectedOn (· ≤ ·) J

/-- An ideal is closed under binary joins. -/
theorem IsIdl.sup_mem {J : Set K} (hJ : IsIdl J) {a b : K} (ha : a ∈ J) (hb : b ∈ J) :
    a ⊔ b ∈ J := by
  obtain ⟨c, hc, hac, hbc⟩ := hJ.2.2 a ha b hb
  exact hJ.2.1 (sup_le hac hbc) hc

/-- **Xu–Ji, Lemma 2.1.** A countable ideal has a cofinal increasing sequence. -/
theorem exists_cofinal_seq [Countable K] {J : Set K} (hJ : IsIdl J) :
    ∃ p : ℕ → K, Monotone p ∧ (∀ n, p n ∈ J) ∧ ∀ j ∈ J, ∃ n, j ≤ p n := by
  obtain ⟨e, he⟩ := (Set.to_countable J).exists_eq_range hJ.1
  have hmem : ∀ n, e n ∈ J := fun n ↦ he ▸ mem_range_self n
  refine ⟨partialSups e, (partialSups e).monotone, fun n ↦ ?_, fun j hj ↦ ?_⟩
  · induction n with
    | zero => rw [partialSups_zero]; exact hmem 0
    | succ n ih =>
      rw [← Order.succ_eq_add_one, partialSups_succ]
      exact hJ.sup_mem ih (hmem _)
  · obtain ⟨n, rfl⟩ := he ▸ hj
    exact ⟨n, le_partialSups e n⟩

/-- **Xu–Ji, Lemma 3.1.** In a countable meet-continuous complete lattice, let `p` be an
increasing sequence. Every nonempty set `S` below `⨆ n, p n` has a point `t` that is isolated
in `S` by a single meet coordinate `· ⊓ p m`. -/
theorem exists_isolated [Countable K] (hK : MeetContinuous K) {p : ℕ → K} (hp : Monotone p)
    {S : Set K} (hS : S.Nonempty) (hSr : ∀ y ∈ S, y ≤ ⨆ n, p n) :
    ∃ t ∈ S, ∃ m, ∀ y ∈ S, y ⊓ p m = t ⊓ p m → y = t := by
  by_contra! hne
  set r := ⨆ n, p n with hr
  obtain ⟨e, he⟩ := exists_surjective_nat K
  -- distinct points below `r` differ at all late meet coordinates
  have hshift : ∀ w ≤ r, ∀ m, w = ⨆ n, w ⊓ p (n + (m + 1)) := fun w hw m ↦ by
    rw [← hK.inf_iSup w (fun a b h ↦ hp (Nat.add_le_add_right h _)), hp.iSup_nat_add,
      ← hr, inf_eq_left.2 hw]
  have sep : ∀ y z, y ≤ r → z ≤ r → y ≠ z → ∀ m, ∃ m' > m, y ⊓ p m' ≠ z ⊓ p m' := by
    intro y z hy hz hyz m
    by_contra! h
    apply hyz
    rw [hshift y hy m, hshift z hz m]
    exact iSup_congr fun n ↦ h _ (by omega)
  -- one step of the diagonal construction
  have hstep : ∀ (n : ℕ) (s : ℕ × K), s.2 ∈ S → ∃ s' : ℕ × K, s'.2 ∈ S ∧ s.1 < s'.1 ∧
      s'.2 ⊓ p s.1 = s.2 ⊓ p s.1 ∧ s'.2 ⊓ p s'.1 ≠ e n ⊓ r ⊓ p s'.1 := by
    rintro n ⟨m, w⟩ hw
    obtain ⟨y', hy'S, hy'm, hy'w⟩ := hne w hw m
    obtain ⟨y, hyS, hym, hye⟩ : ∃ y ∈ S, y ⊓ p m = w ⊓ p m ∧ y ≠ e n ⊓ r := by
      by_cases hwe : w = e n ⊓ r
      · exact ⟨y', hy'S, hy'm, hwe ▸ hy'w⟩
      · exact ⟨w, hw, rfl, hwe⟩
    obtain ⟨m', hm', hne'⟩ := sep y (e n ⊓ r) (hSr y hyS) inf_le_right hye m
    exact ⟨(m', y), hyS, hm', hym, hne'⟩
  choose! f hfS hflt hfeq hfne using hstep
  obtain ⟨w₀, hw₀⟩ := hS
  obtain ⟨st, hst0, hst⟩ : ∃ st : ℕ → ℕ × K, st 0 = (0, w₀) ∧ ∀ n, st (n + 1) = f n (st n) :=
    ⟨fun n ↦ Nat.rec (0, w₀) (fun n s ↦ f n s) n, rfl, fun _ ↦ rfl⟩
  have hS' : ∀ n, (st n).2 ∈ S := by
    intro n
    induction n with
    | zero => rw [hst0]; exact hw₀
    | succ n ih => rw [hst]; exact hfS n _ ih
  set m := fun n ↦ (st n).1 with hm
  set b := fun n ↦ (st n).2 ⊓ p (m n) with hb
  have hmono : Monotone m := monotone_nat_of_le_succ fun n ↦ by
    simp only [hm, hst]; exact (hflt n _ (hS' n)).le
  have hpm : ∀ {k n}, k ≤ n → p (m k) ≤ p (m n) := fun h ↦ hp (hmono h)
  -- `b (n + 1)` restricts to `b n`
  have hb1 : ∀ n, b (n + 1) ⊓ p (m n) = b n := fun n ↦ by
    simp only [hb, inf_assoc, inf_eq_right.2 (hpm (Nat.le_succ n))]
    simp only [hm, hst]
    exact hfeq n _ (hS' n)
  have hbmono : Monotone b := monotone_nat_of_le_succ fun n ↦ by
    rw [← hb1 n]; exact inf_le_left
  have hbk : ∀ n k, n ≤ k → b k ⊓ p (m n) = b n := by
    intro n k hnk
    induction k, hnk using Nat.le_induction with
    | base => exact inf_eq_left.2 inf_le_right
    | succ k hnk ih =>
      rw [← inf_eq_right.2 (hpm hnk), ← inf_assoc, hb1 k, ih]
  set bb := ⨆ n, b n
  have hbb : ∀ n, bb ⊓ p (m n) = b n := by
    intro n
    rw [inf_comm, hK.inf_iSup _ hbmono]
    refine le_antisymm (iSup_le fun k ↦ ?_) ?_
    · rcases le_total n k with h | h
      · rw [inf_comm, hbk n k h]
      · exact inf_le_right.trans (hbmono h)
    · exact le_iSup_of_le n (by rw [inf_comm, hbk n n le_rfl])
  have hbbr : bb ≤ r := iSup_le fun n ↦ inf_le_right.trans (le_iSup p _)
  obtain ⟨N, hN⟩ := he bb
  apply hfne N (st N) (hS' N)
  rw [← hst, hN, inf_eq_left.2 hbbr]
  exact (hbb (N + 1)).symm

/-- **Xu–Ji, Lemma 3.2.** A nonprincipal ideal `J` of a countable meet-continuous complete
lattice contains a punctured interval `[s, t)` whose supremum `t` lies outside `J`. -/
theorem exists_punctured [Countable K] (hK : MeetContinuous K) {J : Set K} (hJ : IsIdl J)
    (hr : sSup J ∉ J) :
    ∃ s t, s ∈ J ∧ s ≤ t ∧ t ≤ sSup J ∧ t ∉ J ∧ Ico s t ⊆ J ∧ sSup (Ico s t) = t := by
  obtain ⟨p, hp, hpJ, hcof⟩ := exists_cofinal_seq hJ
  have hrp : sSup J = ⨆ n, p n := le_antisymm
    (sSup_le fun j hj ↦ let ⟨n, hn⟩ := hcof j hj; hn.trans (le_iSup p n))
    (iSup_le fun n ↦ le_sSup (hpJ n))
  obtain ⟨t, ⟨htr, htJ⟩, m, hiso⟩ := exists_isolated hK hp (S := {y | y ≤ sSup J ∧ y ∉ J})
    ⟨_, le_rfl, hr⟩ fun y hy ↦ hrp ▸ hy.1
  have hsJ : t ⊓ p m ∈ J := hJ.2.1 inf_le_right (hpJ m)
  have hIco : Ico (t ⊓ p m) t ⊆ J := by
    rintro x ⟨hsx, hxt⟩
    by_contra hxJ
    have hxm : x ⊓ p m = t ⊓ p m :=
      le_antisymm (inf_le_inf_right _ hxt.le) (le_inf hsx inf_le_right)
    exact hxt.ne (hiso x ⟨hxt.le.trans htr, hxJ⟩ hxm)
  refine ⟨t ⊓ p m, t, hsJ, inf_le_left, htr, htJ, hIco, ?_⟩
  refine le_antisymm (sSup_le fun x hx ↦ hx.2.le) ?_
  calc t = t ⊓ ⨆ n, p n := (inf_eq_left.2 (hrp ▸ htr)).symm
    _ = ⨆ n, t ⊓ p n := hK.inf_iSup t hp
    _ ≤ sSup (Ico (t ⊓ p m) t) := iSup_le fun n ↦ by
        have hmem : t ⊓ p (n + m) ∈ J := hJ.2.1 inf_le_right (hpJ _)
        refine le_sSup_of_le (b := t ⊓ p (n + m)) ⟨inf_le_inf_left _ (hp (by omega)),
          lt_of_le_of_ne inf_le_left fun h ↦ htJ (h ▸ hmem)⟩ ?_
        exact inf_le_inf_left _ (hp (by omega))

/-! ### The tests -/

/-- The punctured interval `[t ⊓ d, t)` is nonempty, directed and has supremum `t`. -/
def IsTest (t d : K) : Prop :=
  (Ico (t ⊓ d) t).Nonempty ∧ DirectedOn (· ≤ ·) (Ico (t ⊓ d) t) ∧ sSup (Ico (t ⊓ d) t) = t

/-- The test set `{ x ⊔ d | t ⊓ d ≤ x < t }`. -/
def testSet (t d : K) : Set K := (· ⊔ d) '' Ico (t ⊓ d) t

/-- A test set is nonempty. -/
theorem IsTest.nonempty {t d : K} (h : IsTest t d) : (testSet t d).Nonempty := h.1.image _

/-- A test set is directed. -/
theorem IsTest.directedOn {t d : K} (h : IsTest t d) : DirectedOn (· ≤ ·) (testSet t d) := by
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  obtain ⟨z, hz, hxz, hyz⟩ := h.2.1 x hx y hy
  exact ⟨z ⊔ d, ⟨z, hz, rfl⟩, sup_le_sup_right hxz d, sup_le_sup_right hyz d⟩

/-- The supremum of the test set of `(t, d)` is `t ⊔ d`. -/
theorem IsTest.sSup_eq {t d : K} (h : IsTest t d) : sSup (testSet t d) = t ⊔ d := by
  refine le_antisymm (sSup_le ?_) (sup_le ?_ ?_)
  · rintro _ ⟨x, hx, rfl⟩
    exact sup_le_sup_right hx.2.le d
  · conv_lhs => rw [← h.2.2]
    exact sSup_le fun x hx ↦ le_sSup_of_le ⟨x, hx, rfl⟩ le_sup_left
  · obtain ⟨x, hx⟩ := h.1
    exact le_sSup_of_le ⟨x, hx, rfl⟩ le_sup_right

/-- The union of a nonempty chain of ideals is an ideal. -/
theorem isIdl_sUnion {c : Set (Set K)} (hc : IsChain (· ⊆ ·) c) (hne : c.Nonempty)
    (h : ∀ I ∈ c, IsIdl I) : IsIdl (⋃₀ c) := by
  obtain ⟨I₀, hI₀⟩ := hne
  refine ⟨(h I₀ hI₀).1.mono (subset_sUnion_of_mem hI₀), ?_, ?_⟩
  · rintro a b hba ⟨I, hI, ha⟩
    exact ⟨I, hI, (h I hI).2.1 hba ha⟩
  · rintro a ⟨I₁, hI₁, ha⟩ b ⟨I₂, hI₂, hb⟩
    rcases hc.total hI₁ hI₂ with h12 | h21
    · obtain ⟨z, hz, hz'⟩ := (h I₂ hI₂).2.2 a (h12 ha) b hb
      exact ⟨z, ⟨I₂, hI₂, hz⟩, hz'⟩
    · obtain ⟨z, hz, hz'⟩ := (h I₁ hI₁).2.2 a ha b (h21 hb)
      exact ⟨z, ⟨I₁, hI₁, hz⟩, hz'⟩

/-- **Xu–Ji, Proposition 3.3.** In a countable meet-continuous complete lattice, an upper set
that passes every test is Scott open. -/
theorem scottOpen_of_tests [Countable K] (hK : MeetContinuous K) {U : Set K} (hU : IsUpperSet U)
    (h : ∀ t d, IsTest t d → t ⊔ d ∈ U → (testSet t d ∩ U).Nonempty) : ScottOpen U := by
  refine ⟨hU, fun D hD hdir hsup ↦ ?_⟩
  by_contra hDU
  rw [not_nonempty_iff_eq_empty, ← disjoint_iff_inter_eq_empty] at hDU
  set r := sSup D
  let 𝒮 : Set (Set K) := {I | IsIdl I ∧ D ⊆ I ∧ I ⊆ Iic r ∧ Disjoint I U}
  have hD𝒮 : {z | ∃ d ∈ D, z ≤ d} ∈ 𝒮 := by
    refine ⟨⟨hD.mono fun d hd ↦ ⟨d, hd, le_rfl⟩, fun a b hba ⟨d, hd, had⟩ ↦ ⟨d, hd, hba.trans had⟩,
      ?_⟩, fun d hd ↦ ⟨d, hd, le_rfl⟩, fun z ⟨d, hd, hzd⟩ ↦ hzd.trans (le_sSup hd), ?_⟩
    · rintro a ⟨d₁, hd₁, h₁⟩ b ⟨d₂, hd₂, h₂⟩
      obtain ⟨d, hd, h₁d, h₂d⟩ := hdir d₁ hd₁ d₂ hd₂
      exact ⟨d, ⟨d, hd, le_rfl⟩, h₁.trans h₁d, h₂.trans h₂d⟩
    · rw [disjoint_left]
      rintro z ⟨d, hd, hzd⟩ hzU
      exact disjoint_left.1 hDU hd (hU hzd hzU)
  obtain ⟨J, -, hJmax⟩ := zorn_subset_nonempty 𝒮 (fun c hc𝒮 hc hne ↦ ⟨⋃₀ c,
    ⟨isIdl_sUnion hc hne fun I hI ↦ (hc𝒮 hI).1,
      let ⟨I, hI⟩ := hne; (hc𝒮 hI).2.1.trans (subset_sUnion_of_mem hI),
      sUnion_subset fun I hI ↦ (hc𝒮 hI).2.2.1,
      disjoint_sUnion_left.2 fun I hI ↦ (hc𝒮 hI).2.2.2⟩,
    fun _ ↦ subset_sUnion_of_mem⟩) _ hD𝒮
  obtain ⟨⟨hJ, hDJ, hJr, hJU⟩, hmax⟩ := hJmax
  have hsJ : sSup J = r := le_antisymm (sSup_le hJr) (sSup_le_sSup hDJ)
  have hrJ : sSup J ∉ J := fun h ↦ disjoint_left.1 hJU h (hsJ ▸ hsup)
  obtain ⟨s, t, hs, hst, htr, htJ, hIco, hsup'⟩ := exists_punctured hK hJ hrJ
  rw [hsJ] at htr
  -- maximality: some `d₀ ∈ J` has `t ⊔ d₀ ∈ U`
  obtain ⟨d₀, hd₀, hd₀U⟩ : ∃ d₀ ∈ J, t ⊔ d₀ ∈ U := by
    by_contra! hno
    let J' : Set K := {z | ∃ j ∈ J, z ≤ j ⊔ t}
    have hJ' : J' ∈ 𝒮 := by
      refine ⟨⟨let ⟨j, hj⟩ := hJ.1; ⟨j, j, hj, le_sup_left⟩,
        fun a b hba ⟨j, hj, haj⟩ ↦ ⟨j, hj, hba.trans haj⟩, ?_⟩,
        fun d hd ↦ ⟨d, hDJ hd, le_sup_left⟩,
        fun z ⟨j, hj, hzj⟩ ↦ hzj.trans (sup_le (hJr hj) htr), ?_⟩
      · rintro a ⟨j₁, hj₁, h₁⟩ b ⟨j₂, hj₂, h₂⟩
        exact ⟨(j₁ ⊔ j₂) ⊔ t, ⟨j₁ ⊔ j₂, hJ.sup_mem hj₁ hj₂, le_rfl⟩,
          h₁.trans (sup_le_sup_right le_sup_left t), h₂.trans (sup_le_sup_right le_sup_right t)⟩
      · rw [disjoint_left]
        rintro z ⟨j, hj, hzj⟩ hzU
        exact hno j hj (sup_comm j t ▸ hU hzj hzU)
    have hJJ' := hmax hJ' fun j hj ↦ ⟨j, hj, le_sup_left⟩
    obtain ⟨j, hj⟩ := hJ.1
    exact htJ (hJJ' ⟨j, hj, le_sup_right⟩)
  set d := s ⊔ d₀
  have hdJ : d ∈ J := hJ.sup_mem hs hd₀
  have hsa : s ≤ t ⊓ d := le_inf hst le_sup_left
  have hIco' : Ico (t ⊓ d) t ⊆ J := fun x hx ↦ hIco ⟨hsa.trans hx.1, hx.2⟩
  have hlt : ∀ x ∈ J, x ≤ t → x < t := fun x hx hxt ↦ lt_of_le_of_ne hxt fun h ↦ htJ (h ▸ hx)
  have htest : IsTest t d := by
    have hamem : t ⊓ d ∈ Ico (t ⊓ d) t := ⟨le_rfl, lt_of_le_of_ne inf_le_left fun h ↦
      htJ (hJ.2.1 (h ▸ inf_le_right) hdJ)⟩
    refine ⟨⟨_, hamem⟩, ?_, ?_⟩
    · intro x hx y hy
      exact ⟨x ⊔ y, ⟨hx.1.trans le_sup_left, hlt _ (hJ.sup_mem (hIco' hx) (hIco' hy))
        (sup_le hx.2.le hy.2.le)⟩, le_sup_left, le_sup_right⟩
    · refine le_antisymm (sSup_le fun x hx ↦ hx.2.le) ?_
      conv_lhs => rw [← hsup']
      refine sSup_le fun x hx ↦ le_sSup_of_le (b := x ⊔ t ⊓ d) ⟨le_sup_right, ?_⟩ le_sup_left
      exact hlt _ (hJ.sup_mem (hIco hx) (hIco' hamem)) (sup_le hx.2.le inf_le_left)
  obtain ⟨_, ⟨x, hx, rfl⟩, hxU⟩ :=
    h t d htest (hU (sup_le_sup_left le_sup_right t) hd₀U)
  exact disjoint_left.1 hJU (hJ.sup_mem (hIco' hx) hdJ) hxU

end TopologyByExample.OpenProblems.Solutions.ScottSober
