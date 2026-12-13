/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# A Rothberger subgroup of the Baer–Specker group with a non-Menger-bounded square

Under CH we answer Problem 4.1 of the SPM Bulletin 21 (June 2007), also Problem F761(B)
in the appendix of the preprint *Squares of Menger-bounded groups* by Machura, Shelah
and Tsaban. We obtain the Rothberger property even for arbitrary open covers.

At each countable stage we choose two new generators whose coordinatewise absolute maximum
exceeds a given function. All earlier selections of open sets must still cover the enlarged
group. For each linear combination of the new generators we can make its tail vanish while
respecting the lower bounds. Since the group contains every finitely supported sequence,
this makes each requirement dense in a suitable product of discrete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Filter Function Topology TopologicalSpace Cardinal
open TopologyByExample.SelectionPrinciples
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2447

private abbrev Seq := ℕ → ℤ

/-- The countable subgroup of sequences with finite support. -/
private def initial : AddSubgroup Seq where
  carrier := {x | ∀ᶠ n in atTop, x n = 0}
  zero_mem' := Eventually.of_forall fun _ ↦ rfl
  add_mem' := by
    intro x y hx hy
    exact (Eventually.and hx hy).mono fun n h ↦ by simp [h.1, h.2]
  neg_mem' := by
    intro x hx
    exact Eventually.mono hx fun n h ↦ by simp [h]

private theorem initial_countable : (initial : Set Seq).Countable := by
  let pad : (Σ m : ℕ, Fin m → ℤ) → Seq :=
    fun p n ↦ if h : n < p.1 then p.2 ⟨n, h⟩ else 0
  refine (countable_range pad).mono ?_
  intro x hx
  obtain ⟨m, hm⟩ := eventually_atTop.1 (show ∀ᶠ n in atTop, x n = 0 from hx)
  refine ⟨⟨m, fun i ↦ x i⟩, ?_⟩
  funext n
  by_cases hn : n < m
  · simp [pad, hn]
  · simp [pad, hn, hm n (le_of_not_gt hn)]

private abbrev Choices (f : ℕ → ℕ) :=
  ∀ n : ℕ, {p : ℤ × ℤ // f n < max p.1.natAbs p.2.natAbs}

private theorem cancel_pair (m : ℕ) (k l : ℤ) :
    ∃ p : ℤ × ℤ, m < max p.1.natAbs p.2.natAbs ∧ k * p.1 + l * p.2 = 0 := by
  have hlarge (z : ℤ) (hz : z ≠ 0) : m < (((m + 1 : ℕ) : ℤ) * z).natAbs := by
    rw [Int.natAbs_mul, Int.natAbs_natCast]
    exact lt_of_lt_of_le (Nat.lt_succ_self m) (Nat.le_mul_of_pos_right _ (Int.natAbs_pos.2 hz))
  by_cases hk : k = 0
  · exact ⟨((m + 1 : ℕ), 0),
      lt_max_of_lt_left (by simp only [Int.natAbs_natCast, Nat.lt_succ_self]), by simp [hk]⟩
  · refine ⟨(((m + 1 : ℕ) : ℤ) * l, ((m + 1 : ℕ) : ℤ) * -k),
      lt_max_of_lt_right (hlarge _ (neg_ne_zero.mpr hk)), ?_⟩
    dsimp
    ring

private def first {f : ℕ → ℕ} (p : Choices f) : Seq := fun n ↦ (p n).val.1

private def second {f : ℕ → ℕ} (p : Choices f) : Seq := fun n ↦ (p n).val.2

private theorem first_continuous (f : ℕ → ℕ) : Continuous (first (f := f)) :=
  continuous_pi fun n ↦ (continuous_subtypeVal.comp (continuous_apply n)).fst

private theorem second_continuous (f : ℕ → ℕ) : Continuous (second (f := f)) :=
  continuous_pi fun n ↦ (continuous_subtypeVal.comp (continuous_apply n)).snd

/-- One linear combination can be made finitely supported off any prescribed prefix. -/
private theorem dense_requirement (f : ℕ → ℕ) (H : AddSubgroup Seq) (hi : initial ≤ H)
    (O : Set Seq) (hO : (H : Set Seq) ⊆ O) (h : H) (k l : ℤ) :
    Dense {p : Choices f | h.val + (k • first p + l • second p) ∈ O} := by
  choose q hq hzero using fun n ↦ cancel_pair (f n) k l
  intro p
  let v : ℕ → Choices f := fun m n ↦ if n < m then p n else ⟨q n, hq n⟩
  have hv : Tendsto v atTop (𝓝 p) := by
    refine tendsto_pi_nhds.2 fun n ↦ tendsto_nhds_of_eventually_eq ?_
    exact (eventually_gt_atTop n).mono fun m hm ↦ ite_eq_left hm
  refine mem_closure_of_tendsto hv (Eventually.of_forall fun m ↦ ?_)
  apply hO
  apply H.add_mem h.property
  apply hi
  change ∀ᶠ n in atTop, (k • first (v m) + l • second (v m)) n = 0
  filter_upwards [eventually_ge_atTop m] with n hn
  simpa [first, second, v, not_lt.mpr hn] using hzero n

private def enlarge (H : AddSubgroup Seq) (a b : Seq) : AddSubgroup Seq :=
  H ⊔ (AddSubgroup.zmultiples a ⊔ AddSubgroup.zmultiples b)

private theorem enlarge_repr {H : AddSubgroup Seq} {a b x : Seq} (hx : x ∈ enlarge H a b) :
    ∃ (h : H) (k l : ℤ), h.val + (k • a + l • b) = x := by
  obtain ⟨h, hh, y, hy, rfl⟩ := AddSubgroup.mem_sup.1 hx
  obtain ⟨u, hu, v, hv, rfl⟩ := AddSubgroup.mem_sup.1 hy
  obtain ⟨k, rfl⟩ := AddSubgroup.mem_zmultiples_iff.1 hu
  obtain ⟨l, rfl⟩ := AddSubgroup.mem_zmultiples_iff.1 hv
  exact ⟨⟨h, hh⟩, k, l, rfl⟩

private theorem enlarge_countable {H : AddSubgroup Seq} (hc : (H : Set Seq).Countable)
    (a b : Seq) : (enlarge H a b : Set Seq).Countable := by
  let : Countable H := hc.to_subtype
  refine (countable_range fun t : H × ℤ × ℤ ↦ t.1.val + (t.2.1 • a + t.2.2 • b)).mono ?_
  intro x hx
  obtain ⟨h, k, l, he⟩ := enlarge_repr hx
  exact ⟨(h, k, l), he⟩

/-- A countable group with all the open sets in which it must stay. -/
private structure Stage where
  group : AddSubgroup Seq
  countable : (group : Set Seq).Countable
  initial_le : initial ≤ group
  opens : Set (Set Seq)
  countable_opens : opens.Countable
  isOpen : ∀ O ∈ opens, IsOpen O
  subset : ∀ O ∈ opens, (group : Set Seq) ⊆ O

/-- Preservation of all old covers and creation of a pair defeating a given bound. -/
private theorem extension (s : Stage) (f : ℕ → ℕ) :
    ∃ p : Choices f, ∀ O ∈ s.opens, (enlarge s.group (first p) (second p) : Set Seq) ⊆ O := by
  let : Countable s.group := s.countable.to_subtype
  let : Countable s.opens := s.countable_opens.to_subtype
  have : Nonempty (Choices f) := by
    choose q hq _ using fun n ↦ cancel_pair (f n) 0 0
    exact ⟨fun n ↦ ⟨q n, hq n⟩⟩
  let U (t : s.opens × s.group × ℤ × ℤ) : Set (Choices f) :=
    {p | t.2.1.val + (t.2.2.1 • first p + t.2.2.2 • second p) ∈ t.1.val}
  have ho : ∀ t, IsOpen (U t) := by
    rintro ⟨O, h, k, l⟩
    exact (s.isOpen O O.property).preimage
      ((continuous_const (y := h.val)).add
        (((first_continuous f).zsmul k).add ((second_continuous f).zsmul l)))
  have hd : ∀ t, Dense (U t) := by
    rintro ⟨O, h, k, l⟩
    exact dense_requirement f s.group s.initial_le O (s.subset O O.property) h k l
  obtain ⟨p, hp⟩ := (dense_iInter_of_isOpen ho hd).nonempty
  refine ⟨p, fun O hO x hx ↦ ?_⟩
  obtain ⟨h, k, l, rfl⟩ := enlarge_repr hx
  exact mem_iInter.1 hp (⟨O, hO⟩, h, k, l)

private instance : Preorder Stage where
  le s t := s.group ≤ t.group ∧ s.opens ⊆ t.opens
  le_refl _ := ⟨le_rfl, Subset.rfl⟩
  le_trans _ _ _ h k := ⟨h.1.trans k.1, h.2.trans k.2⟩

private def start : Stage where
  group := initial
  countable := initial_countable
  initial_le := le_rfl
  opens := ∅
  countable_opens := countable_empty
  isOpen _ h := h.elim
  subset _ h := h.elim

variable {ι : Type} [LinearOrder ι]

private theorem chain_directed {s : ι → Stage} (hs : Monotone s) :
    Directed (· ≤ ·) (fun i ↦ (s i).group) :=
  fun i j ↦ ⟨max i j, (hs (le_max_left i j)).1, (hs (le_max_right i j)).1⟩

/-- Each open requirement anywhere in the chain covers the union of all the groups. -/
private theorem chain_subset [Nonempty ι] {s : ι → Stage} (hs : Monotone s) (i : ι)
    {O : Set Seq} (hO : O ∈ (s i).opens) :
    (↑(⨆ j, (s j).group) : Set Seq) ⊆ O := by
  intro x hx
  obtain ⟨j, hj⟩ := (AddSubgroup.mem_iSup_of_directed (chain_directed hs)).1 hx
  exact (s (max i j)).subset O ((hs (le_max_left i j)).2 hO) ((hs (le_max_right i j)).1 hj)

private theorem upper_bound [Countable ι] {s : ι → Stage} (hs : Monotone s) :
    ∃ t : Stage, ∀ i, s i ≤ t := by
  cases isEmpty_or_nonempty ι with
  | inl h => exact ⟨start, fun i ↦ isEmptyElim i⟩
  | inr h =>
    obtain ⟨i⟩ := h
    have : Nonempty ι := ⟨i⟩
    refine ⟨{
      group := ⨆ j, (s j).group
      countable := ?_
      initial_le := (s i).initial_le.trans (le_iSup (fun j ↦ (s j).group) i)
      opens := ⋃ j, (s j).opens
      countable_opens := countable_iUnion fun j ↦ (s j).countable_opens
      isOpen := ?_
      subset := ?_
    }, fun j ↦ ⟨le_iSup (fun k ↦ (s k).group) j, subset_iUnion (fun k ↦ (s k).opens) j⟩⟩
    · rw [AddSubgroup.coe_iSup_of_directed (chain_directed hs)]
      exact countable_iUnion fun j ↦ (s j).countable
    · intro O hO
      obtain ⟨j, hj⟩ := mem_iUnion.1 hO
      exact (s j).isOpen O hj
    · intro O hO
      obtain ⟨j, hj⟩ := mem_iUnion.1 hO
      exact chain_subset hs j hj

private abbrev Index := (ℵ₁ : Cardinal.{0}).ord.ToType

private theorem index_countable (i : Index) : (Iio i).Countable := by
  rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff]
  simpa [Index] using Cardinal.mk_Iio_lt i (by simp [Index])

/-- Recursion along the first uncountable ordinal meeting one requirement per step. -/
private theorem build_chain (P : Index → Stage → Prop)
    (step : ∀ i s, ∃ t ≥ s, P i t) :
    ∃ s : Index → Stage, Monotone s ∧ ∀ i, P i (s i) := by
  have next (i : Index) (r : (j : Index) → j < i → Stage) :
      ∃ t, P i t ∧ (Monotone (fun j : Iio i ↦ r j j.property) → ∀ j (h : j < i), r j h ≤ t) := by
    by_cases hm : Monotone (fun j : Iio i ↦ r j j.property)
    · have : Countable (Iio i) := (index_countable i).to_subtype
      obtain ⟨u, hu⟩ := upper_bound hm
      obtain ⟨t, ht, hp⟩ := step i u
      exact ⟨t, hp, fun _ j h ↦ (hu ⟨j, h⟩).trans ht⟩
    · obtain ⟨t, -, hp⟩ := step i start
      exact ⟨t, hp, fun h ↦ (hm h).elim⟩
  choose F hF using next
  let s : Index → Stage := wellFounded_lt.fix (C := fun _ ↦ Stage) F
  have he (i : Index) : s i = F i (fun j _ ↦ s j) := wellFounded_lt.fix_eq F i
  have hs (i : Index) : ∀ j, j < i → s j ≤ s i := by
    refine wellFounded_lt.induction (C := fun i ↦ ∀ j, j < i → s j ≤ s i) i ?_
    intro i ih j hj
    rw [he i]
    apply (hF i (fun k _ ↦ s k)).2 _ j hj
    intro a b hab
    rcases (show a.val ≤ b.val from hab).eq_or_lt with h | h
    · exact le_of_eq (congrArg s h)
    · exact ih b.val (mem_Iio.mp b.property) a.val h
  refine ⟨s, monotone_iff_forall_lt.2 (fun _ j h ↦ hs j _ h), fun i ↦ ?_⟩
  rw [he i]
  exact (hF i _).1

/-- Under CH the same index type can list both bounds and coded sequences of covers. -/
private theorem lists (hCH : continuum.{0} = ℵ₁) :
    ∃ (f : Index → ℕ → ℕ) (U : Index → ℕ → Set ℕ), Surjective f ∧ Surjective U := by
  obtain ⟨f⟩ : Nonempty (Index ≃ (ℕ → ℕ)) := by
    apply Cardinal.eq.1
    simpa [Index, aleph0_power_aleph0] using hCH.symm
  obtain ⟨U⟩ : Nonempty (Index ≃ (ℕ → Set ℕ)) := by
    apply Cardinal.eq.1
    simpa [Index, mk_set, two_power_aleph0, continuum_power_aleph0] using hCH.symm
  exact ⟨f, U, f.surjective, U.surjective⟩

private def Beats (f : ℕ → ℕ) (H : AddSubgroup Seq) : Prop :=
  ∃ a ∈ H, ∃ b ∈ H, ∀ n, f n < max (a n).natAbs (b n).natAbs

private def Covers (B : ℕ → Set Seq) (U : ℕ → Set ℕ) (H : AddSubgroup Seq) : Prop :=
  ∀ n, ∀ x ∈ H, ∃ m ∈ U n, x ∈ B m

private def Selected (B : ℕ → Set Seq) (U : ℕ → Set ℕ) (s : Stage) : Prop :=
  Covers B U s.group → ∃ k : ℕ → ℕ, (∀ n, k n ∈ U n) ∧ (⋃ n, B (k n)) ∈ s.opens

private theorem meet_pair (f : ℕ → ℕ) (s : Stage) :
    ∃ t ≥ s, Beats f t.group := by
  obtain ⟨p, hp⟩ := extension s f
  refine ⟨{
    group := enlarge s.group (first p) (second p)
    countable := enlarge_countable s.countable _ _
    initial_le := s.initial_le.trans le_sup_left
    opens := s.opens
    countable_opens := s.countable_opens
    isOpen := s.isOpen
    subset := hp
  }, ⟨le_sup_left, Subset.rfl⟩, first p, ?_, second p, ?_, fun n ↦ (p n).property⟩
  · exact (le_sup_left.trans le_sup_right : AddSubgroup.zmultiples (first p) ≤
      enlarge s.group (first p) (second p)) (AddSubgroup.mem_zmultiples _)
  · exact (le_sup_right.trans le_sup_right : AddSubgroup.zmultiples (second p) ≤
      enlarge s.group (first p) (second p)) (AddSubgroup.mem_zmultiples _)

private theorem meet_both (B : ℕ → Set Seq) (hB : ∀ m, IsOpen (B m))
    (f : ℕ → ℕ) (U : ℕ → Set ℕ) (s : Stage) :
    ∃ u ≥ s, Beats f u.group ∧ Selected B U u := by
  obtain ⟨t, hst, ht⟩ := meet_pair f s
  by_cases h : Covers B U t.group
  · have : Countable t.group := t.countable.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat t.group
    choose k hk hx using fun n ↦ h n (e n) (e n).property
    let O := ⋃ n, B (k n)
    have ho : IsOpen O := isOpen_iUnion fun n ↦ hB (k n)
    have hsub : (t.group : Set Seq) ⊆ O := by
      intro x hx'
      obtain ⟨n, hn⟩ := he ⟨x, hx'⟩
      refine mem_iUnion.2 ⟨n, ?_⟩
      simpa only [hn] using hx n
    refine ⟨{
      group := t.group
      countable := t.countable
      initial_le := t.initial_le
      opens := insert O t.opens
      countable_opens := t.countable_opens.insert O
      isOpen := ?_
      subset := ?_
    }, hst.trans ⟨le_rfl, subset_insert _ _⟩, ht, fun _ ↦ ⟨k, hk, mem_insert _ _⟩⟩
    · rintro V (rfl | hV)
      · exact ho
      · exact t.isOpen V hV
    · rintro V (rfl | hV)
      · exact hsub
      · exact t.subset V hV
  · exact ⟨t, hst, ht, fun h' ↦ (h h').elim⟩

private theorem construct (hCH : continuum.{0} = ℵ₁)
    (B : ℕ → Set Seq) (hB : ∀ m, IsOpen (B m)) :
    ∃ G : AddSubgroup Seq, (∀ f, Beats f G) ∧
      ∀ U, Covers B U G → ∃ k : ℕ → ℕ, (∀ n, k n ∈ U n) ∧ (G : Set Seq) ⊆ ⋃ n, B (k n) := by
  obtain ⟨f, U, hf, hU⟩ := lists hCH
  obtain ⟨s, hs, hp⟩ := build_chain
    (fun i t ↦ Beats (f i) t.group ∧ Selected B (U i) t)
    (fun i ↦ meet_both B hB (f i) (U i))
  have : Nonempty Index := (hf (fun _ ↦ 0)).elim fun i _ ↦ ⟨i⟩
  let G := ⨆ i, (s i).group
  have hG (i : Index) : (s i).group ≤ G := le_iSup (fun j ↦ (s j).group) i
  refine ⟨G, ?_, ?_⟩
  · intro g
    obtain ⟨i, rfl⟩ := hf g
    obtain ⟨a, ha, b, hb, hab⟩ := (hp i).1
    exact ⟨a, hG i ha, b, hG i hb, hab⟩
  · intro V hV
    obtain ⟨i, rfl⟩ := hU V
    obtain ⟨k, hk, hk'⟩ := (hp i).2 fun n x hx ↦ hV n x (hG i hx)
    exact ⟨k, hk, chain_subset hs i hk'⟩

/-- Allow covers containing the whole space so that translated neighbourhoods need no
special case. -/
private def SingleChoice (G : AddSubgroup Seq) : Prop :=
  ∀ A : ℕ → Set (Set G), (∀ n (x : G), ∃ V ∈ A n, IsOpen V ∧ x ∈ V) →
    ∃ V : ℕ → Set G, (∀ n, V n ∈ A n) ∧ ∀ x, ∃ n, x ∈ V n

private theorem singleChoice_of_basis (G : AddSubgroup Seq) (B : ℕ → Set Seq)
    (hB : IsTopologicalBasis (range B))
    (hselect : ∀ U, Covers B U G →
      ∃ k : ℕ → ℕ, (∀ n, k n ∈ U n) ∧ (G : Set Seq) ⊆ ⋃ n, B (k n)) :
    SingleChoice G := by
  intro A hA
  let U (n : ℕ) := {m | ∃ V ∈ A n, (Subtype.val : G → Seq) ⁻¹' B m ⊆ V}
  have hu : Covers B U G := by
    intro n x hx
    obtain ⟨V, hv, ho, hV⟩ := hA n ⟨x, hx⟩
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.1 ho
    obtain ⟨_, ⟨m, rfl⟩, hm, hsub⟩ := hB.exists_subset_of_mem_open (show x ∈ W from hV) hw
    exact ⟨m, ⟨_, hv, preimage_mono hsub⟩, hm⟩
  obtain ⟨k, hk, hcov⟩ := hselect U hu
  choose V hV hsub using fun n ↦ show ∃ V ∈ A n, (Subtype.val : G → Seq) ⁻¹' B (k n) ⊆ V
    from hk n
  refine ⟨V, hV, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hcov x.property)
  exact ⟨n, hsub n hn⟩

private theorem rothberger {G : AddSubgroup Seq} (h : SingleChoice G) :
    IsRothbergerSpace G := by
  intro A hA
  have hA' (n : ℕ) (x : G) : ∃ V ∈ A n, IsOpen V ∧ x ∈ V := by
    obtain ⟨V, hv, hx⟩ := (hA n).covers x
    exact ⟨V, hv, (hA n).isOpen V hv, hx⟩
  obtain ⟨V, hV, hcov⟩ := h A hA'
  refine ⟨V, hV, ⟨⟨range_nonempty _, fun x ↦ ?_, ?_⟩, ?_⟩⟩
  · obtain ⟨n, hn⟩ := hcov x
    exact ⟨V n, mem_range_self _, hn⟩
  · rintro ⟨n, hn⟩
    exact (hA n).not_univ (hn ▸ hV n)
  · rintro _ ⟨n, rfl⟩
    exact (hA n).isOpen _ (hV n)

private theorem rothberger_bounded {G : AddSubgroup Seq} (h : SingleChoice G) :
    IsRothbergerBoundedAddGroup G := by
  intro U hU
  let V (n : ℕ) (g : G) := {x : G | x - g ∈ U n}
  have hv (n : ℕ) (x : G) : ∃ W ∈ range (V n), IsOpen W ∧ x ∈ W := by
    refine ⟨V n x, mem_range_self _, (hU n).1.preimage (continuous_id.sub continuous_const), ?_⟩
    simpa [V] using (hU n).2
  obtain ⟨W, hW, hcov⟩ := h (fun n ↦ range (V n)) hv
  choose g hg using hW
  refine ⟨g, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hcov x
  rw [← hg n] at hn
  exact ⟨n, x - g n, hn, (add_sub_cancel _ _).symm⟩

private theorem square {G : AddSubgroup Seq} (h : ∀ f, Beats f G) :
    ¬ IsMengerBoundedAddGroup (G × G) := by
  let V (n : ℕ) := {p : G × G | p.1.val n = 0 ∧ p.2.val n = 0}
  have hv (n : ℕ) : IsOpen (V n) ∧ (0 : G × G) ∈ V n := by
    have ho : IsOpen {x : G | x.val n = 0} :=
      (isOpen_discrete ({0} : Set ℤ)).preimage (show Continuous (fun x : G ↦ x.val n) from
        (continuous_apply n).comp continuous_subtypeVal)
    exact ⟨(ho.preimage continuous_fst).inter (ho.preimage continuous_snd), rfl, rfl⟩
  intro hM
  obtain ⟨F, hF⟩ := hM V hv
  let size (n : ℕ) (p : G × G) := max (p.1.val n).natAbs (p.2.val n).natAbs
  obtain ⟨a, ha, b, hb, hab⟩ := h (fun n ↦ (F n).sup (size n))
  obtain ⟨n, p, hp, u, hu, he⟩ := hF (⟨a, ha⟩, ⟨b, hb⟩)
  have hsize : (F n).sup (size n) < size n (p + u) := by
    rw [← he]
    exact hab n
  have hu₁ : u.1.val n = 0 := hu.1
  have hu₂ : u.2.val n = 0 := hu.2
  have heq : size n (p + u) = size n p := by simp [size, hu₁, hu₂]
  rw [heq] at hsize
  exact (not_lt_of_ge (Finset.le_sup hp)) hsize

/-- Under CH there is a subgroup of the Baer–Specker group that is Rothberger as a space
and Rothberger-bounded as a group, and whose square fails Menger-boundedness. -/
theorem exists_rothberger_subgroup (hCH : continuum.{0} = ℵ₁) :
    ∃ G : AddSubgroup (ℕ → ℤ), IsRothbergerSpace G ∧
      IsRothbergerBoundedAddGroup G ∧ ¬ IsMengerBoundedAddGroup (G × G) := by
  obtain ⟨b, hc, -, hb⟩ := exists_countable_basis Seq
  obtain ⟨V, hV, -⟩ := hb.exists_subset_of_mem_open (mem_univ (0 : Seq)) isOpen_univ
  obtain ⟨B, rfl⟩ := hc.exists_eq_range ⟨V, hV⟩
  obtain ⟨G, hg, hsel⟩ := construct hCH B fun m ↦ hb.isOpen (mem_range_self m)
  have hG := singleChoice_of_basis G B hb hsel
  exact ⟨G, rothberger hG, rothberger_bounded hG, square hg⟩

/-- The positive answer to SPM Bulletin 21, Problem 4.1 (TBE-OP-2447). -/
theorem proved : SpmChRothbergerBoundedGroupSquareNotMengerBounded := by
  intro hCH
  obtain ⟨G, -, hG⟩ := exists_rothberger_subgroup hCH
  exact ⟨G, hG⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2447
