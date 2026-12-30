/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Spaces.MrowkaDevelop
import TopologyByExample.OpenProblems.Resolved.TransversalFanAdapter
public import TopologyByExample.Forcing.Certificates.Sentence
import TopologyByExample.Forcing.Principles.Coding
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.Submodels.HTheta
import TopologyByExample.Forcing.FarRelationRows.Components
import TopologyByExample.Forcing.Poset.Superset
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Cardinals.Alephs
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Combinatorics.DeltaSystem
import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# Normal squares of locally compact Moore spaces and products of Q-sets

In a product of Cantor tree spaces, every set of pairs of tips is closed.
A pair of tips is the limit of pairs of finite prefixes of the same length.
Separating two complementary sets of tip pairs therefore makes both sets
relative Fσ in the product of the original sets of branches.

For the consistency of a Q-set with a non-Q-set square see J. Brendle,
arXiv:1611.08152.

We use a variation on the reflection argument in Brendle's Main Claim 8.
The forcing uses almost disjointness tests. Each subset of the index set
obtains a test by indexing promises by possible nice names. The finite
conditions and the elementary cardinal estimates adapt TbeOp0380.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1696
noncomputable section

open MrowkaQSetConstruction MrowkaQSet Opit1SetTheoretic

local notation "C" => (ℕ → Bool)

variable {Q R : Set C}

private def tips (Q R : Set C) (S : Set (C × C)) : Set (MrowkaQSet Q × MrowkaQSet R) :=
  {z | ∃ x : Q, ∃ y : R, (x.val, y.val) ∈ S ∧ z = (tip x, tip y)}

private theorem tips_closed (Q R : Set C) (S : Set (C × C)) : IsClosed (tips Q R S) := by
  rw [← isOpen_compl_iff, isOpen_prod_iff]
  rintro (s | x) (t | y) h
  · exact ⟨_, _, isOpen_singleton_node s, isOpen_univ, rfl, trivial, by
      rintro _ ⟨he, _⟩ ⟨_, _, _, rfl⟩
      cases he⟩
  · exact ⟨_, _, isOpen_singleton_node s, isOpen_univ, rfl, trivial, by
      rintro _ ⟨he, _⟩ ⟨_, _, _, rfl⟩
      cases he⟩
  · refine ⟨_, _, isOpen_univ, isOpen_singleton_node t, trivial, rfl, ?_⟩
    rintro _ ⟨_, ht⟩ ⟨_, _, _, rfl⟩
    cases ht
  refine ⟨_, _, isOpen_basicNbhd x 0, isOpen_basicNbhd y 0,
    self_mem_basicNbhd x 0, self_mem_basicNbhd y 0, ?_⟩
  rintro _ ⟨hx, hy⟩ ⟨a, b, hab, rfl⟩
  have hax := (mem_basicNbhd_tip_iff _ _ _).mp hx
  have hby := (mem_basicNbhd_tip_iff _ _ _).mp hy
  exact h ⟨a, b, hab, by rw [hax, hby]⟩

private def approx (Q : Set C) (n : ℕ) (x : C) : MrowkaQSet Q := node (branchPrefix x n)

private theorem c_approx (Q : Set C) (n : ℕ) : Continuous (approx Q n) := by
  refine continuous_def.mpr fun U _ ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦
    ⟨_, ?_, isOpen_cyl _, self_mem_cyl_branchPrefix x n⟩
  intro y hy
  have h := (branchPrefix_eq_iff y x n n).mpr ⟨rfl, (mem_cyl_branchPrefix_iff _ _ _).mp hy⟩
  simpa only [mem_preimage, approx, h] using hx

private theorem limit (x : Q) :
    Tendsto (fun n ↦ approx Q n x.val) atTop (𝓝 (tip x)) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  obtain ⟨k, hk⟩ := isOpen_iff_forall_tip.mp hu x hx
  filter_upwards [eventually_ge_atTop k] with n hn
  exact hk (.inr ⟨n, hn, rfl⟩)

/-- In a normal product, membership in an arbitrary set of branch pairs can be
read eventually from pairs of prefixes of the same length. -/
public theorem read_pairs (h : NormalSpace (MrowkaQSet Q × MrowkaQSet R))
    (S : Set (C × C)) :
    ∃ W : Set (List Bool × List Bool), ∀ x ∈ Q, ∀ y ∈ R,
      ∀ᶠ n in atTop, (branchPrefix x n, branchPrefix y n) ∈ W ↔ (x, y) ∈ S := by
  have hd : Disjoint (tips Q R S) (tips Q R Sᶜ) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, y, hxy, rfl⟩ ⟨a, b, hab, he⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj he |>.imp tip.inj tip.inj
    exact hab hxy
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ :=
    normal_separation (tips_closed _ _ _) (tips_closed _ _ _) hd
  refine ⟨Prod.map node node ⁻¹' U, fun x hx y hy ↦ ?_⟩
  have ht := (limit (Q := Q) ⟨x, hx⟩).prodMk_nhds (limit (Q := R) ⟨y, hy⟩)
  by_cases hxy : (x, y) ∈ S
  · filter_upwards [ht (hu.mem_nhds (ha ⟨_, _, hxy, rfl⟩))] with n hn
    exact iff_of_true hn hxy
  filter_upwards [ht (hv.mem_nhds (hb ⟨_, _, hxy, rfl⟩))] with n hn
  exact iff_of_false (disjoint_left.mp hd.symm hn) hxy

/-- Normality of the product forces every set of branch pairs to be a relative Fσ. -/
public theorem product (h : NormalSpace (MrowkaQSet Q × MrowkaQSet R)) :
    IsQSubset (Q ×ˢ R) := by
  intro S hs
  obtain ⟨W, hw⟩ := read_pairs h S
  let f (n : ℕ) := Prod.map (approx Q n) (approx R n)
  have hf (n) : Continuous (f n) := (c_approx Q n).prodMap (c_approx R n)
  let V : Set (MrowkaQSet Q × MrowkaQSet R) := Prod.map node node '' Wᶜ
  have hv : IsOpen V := by
    apply isOpen_prod_iff.mpr
    rintro x y ⟨⟨s, t⟩, hst, he⟩
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (show (node s, node t) = (x, y) from he)
    refine ⟨_, _, isOpen_singleton_node s, isOpen_singleton_node t, rfl, rfl, ?_⟩
    exact fun _ h ↦ ⟨(s, t), hst, Prod.ext (Eq.symm h.1) (Eq.symm h.2)⟩
  let F (n : ℕ) := ⋂ m ≥ n, f m ⁻¹' Vᶜ
  refine ⟨F, fun n ↦ isClosed_iInter fun m ↦ isClosed_iInter fun _ ↦
    hv.isClosed_compl.preimage (hf m), ?_⟩
  ext ⟨x, y⟩
  constructor
  · intro hxy
    obtain ⟨hx, hy⟩ := hs hxy
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hw x hx y hy)
    refine mem_iUnion.mpr ⟨n, mem_iInter₂.mpr fun m hm ↦ ?_, hs hxy⟩
    rintro ⟨⟨s, t⟩, hst, he⟩
    have he' : (s, t) = (branchPrefix x m, branchPrefix y m) :=
      Prod.ext (node.inj (congrArg Prod.fst he)) (node.inj (congrArg Prod.snd he))
    exact hst (he'.symm ▸ (hn m hm).mpr hxy)
  intro hxy
  obtain ⟨n, hn, hx, hy⟩ := mem_iUnion.mp hxy
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hw x hx y hy)
  apply (hk (max n k) (le_max_right _ _)).mp
  by_contra he
  exact mem_iInter₂.mp hn (max n k) (le_max_left _ _) ⟨_, he, rfl⟩

private theorem normal_square (h : ReedNormalLocallyCompactMooreSquareNormal)
    (hq : IsQSubset Q) : NormalSpace (MrowkaQSet Q × MrowkaQSet Q) := by
  have : CompletelyNormalSpace (MrowkaQSet Q) := completelyNormalSpace_of_relative_fSigma hq
  exact h _ (CompactTraceAdapter.moore
    ⟨⟨inferInstance, inferInstance⟩, MrowkaDevelop.developable⟩) inferInstance inferInstance

/-- The proposed square theorem would make every Q-set have a Q-set square. -/
public theorem square (h : ReedNormalLocallyCompactMooreSquareNormal)
    (hq : IsQSubset Q) : IsQSubset (Q ×ˢ Q) :=
  product (normal_square h hq)

/-- A version of the obstruction using only finite strings to test the order
of the indices of a Q-set, as in the upper triangle in Brendle's argument. -/
public theorem order_obstruction {ι : Type} [LT ι] {x : ι → C}
    (hi : Function.Injective x) (hq : IsQSubset (range x))
    (hbad : ¬ ∃ W : Set (List Bool × List Bool), ∀ i j : ι,
      ∀ᶠ n in atTop, (branchPrefix (x i) n, branchPrefix (x j) n) ∈ W ↔ i < j) :
    ¬ ReedNormalLocallyCompactMooreSquareNormal := by
  intro h
  let S := Prod.map x x '' {z : ι × ι | z.1 < z.2}
  obtain ⟨W, hw⟩ := read_pairs (normal_square h hq) S
  refine hbad ⟨W, fun i j ↦ ?_⟩
  filter_upwards [hw _ (mem_range_self i) _ (mem_range_self j)] with n hn
  exact hn.trans ((hi.prodMap hi).mem_set_image (a := (i, j)))


open Forcing Forcing.TransitiveModel

private abbrev Z := ZFSet.{0}

namespace Ground

open FarRelationRows (snd snd_pair)

local notation "Ω" => (ZFSet.omega : Z)
local notation "P₂" => ZFSet.pair
local notation "×ₛ" => ZFSet.prod

variable {M : Set Z} [TransitiveModel M] {p q u t x y z a b c n k S : Z}

private abbrev H (M : Set Z) [TransitiveModel M] := heredCardLtIn M (aleph3In M)

private theorem hm : H M ∈ M := heredCardLtIn_mem aleph3In_mem

private theorem reg : IsRegularCardinalIn M (aleph3In M) :=
  (isRegularCardinalIn_cardSuccIn aleph2In_mem isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2)).1

private theorem hw : Ω ∈ aleph3In M := alephNatIn_mem_of_lt (m := 0) (n := 3) (by decide)

private theorem hp (ha : a ∈ H M) (hb : b ∈ H M) : P₂ a b ∈ H M :=
  pair_mem_heredCardLtIn aleph3In_mem reg hw ha hb

private theorem hs (ha : a ∈ M) (h : a ⊆ H M) (hi : HasInjectionIn M a (aleph2In M)) :
    a ∈ H M := mem_heredCardLtIn_of_subset aleph3In_mem reg hw ha h
      ⟨_, alephNatIn_mem_succ 2, hi⟩

private theorem hc (ha : a ∈ M) (h : a ⊆ H M) (hi : IsCountableIn M a) : a ∈ H M :=
  hs ha h (hasInjectionIn_trans ha omega_mem aleph2In_mem hi
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2)))

private theorem hn (h : n ∈ Ω) : n ∈ H M :=
  ordinal_mem_heredCardLtIn aleph3In_mem isCardinalIn_aleph3In (omega_subset_alephNatIn 3 h)

private theorem hv (h : x ∈ aleph2In M) : x ∈ H M :=
  ordinal_mem_heredCardLtIn aleph3In_mem isCardinalIn_aleph3In
    (isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_succ 2) h)

/-! ### The forcing order

A condition records positive and negative bits of the subsets of ω indexed by x.
The entry `ban t n` places n in a test set D(t). The promise `cut t x k`
requires x to have a negative bit at each member of D(t) above k.

The index t ranges over H(ℵ₃). For a nice name t, `Says p t x` means that p
extends a member of the antichain for x. This definition makes sense for every t,
without first defining the forcing order or deciding which t are nice names.
After proving ccc, we can show that H(ℵ₃) already contains all the required names. -/

private def facts (S : Z) := ×ₛ (×ₛ S S) (×ₛ Ω Ω)
private def mark (x y : Z) (i : ℕ) (n : Z) := P₂ (P₂ x y) (P₂ (zfNat i) n)
private abbrev yes (x n : Z) := mark x x 0 n
private abbrev no (x n : Z) := mark x x 1 n
private abbrev ban (t n : Z) := mark t t 2 n
private abbrev cut (t x n : Z) := mark t x 3 n
private def supp (p : Z) := dom (dom p) ∪ ran (dom p)
private def Says (p t x : Z) := ∃ r ∈ apply t x, r ⊆ p

private def Raw (M : Set Z) [TransitiveModel M] (p : Z) :=
  (∀ x ∈ H M, ∀ n ∈ Ω, yes x n ∈ p → no x n ∉ p) ∧
  (∀ t ∈ H M, ∀ x ∈ H M, ∀ k ∈ Ω, cut t x k ∈ p → Says p t x) ∧
  ∀ t ∈ H M, ∀ x ∈ H M, ∀ n ∈ Ω, ban t n ∈ p →
    ∀ k ∈ n, cut t x k ∈ p → no x n ∈ p

private def conditions (M : Set Z) [TransitiveModel M] :=
  ZFSet.sep (Raw M) (finSubsetsIn M (facts (H M)))

private theorem fm (hS : S ∈ M) : facts S ∈ M :=
  prod_mem (prod_mem hS hS) (prod_mem omega_mem omega_mem)

private theorem conditions_mem : conditions M ∈ M := by
  have h := hm (M := M)
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  have h₂ := trans (omega_mem (M := M)) (zfNat_mem_omega 2)
  have h₃ := trans (omega_mem (M := M)) (zfNat_mem_omega 3)
  refine sep_mem_of_definable ?_ (finSubsetsIn_mem (fm hm))
  unfold Raw Says yes no ban cut mark
  zfdef

private def Legal (M : Set Z) [TransitiveModel M] (p : Z) := p ∈ conditions M

private theorem nil : Legal M ∅ := by
  refine ZFSet.mem_sep.mpr ⟨empty_mem_finSubsetsIn (fm hm), ?_⟩
  simp [Raw]

private def poset (M : Set Z) [TransitiveModel M] : ForcingPoset M :=
  supersetPoset conditions_mem nil (fun _ _ ↦ ZFSet.empty_subset _)

private theorem le : (poset M).Le p q ↔ Legal M p ∧ Legal M q ∧ q ⊆ p := supersetPoset_le

private theorem Legal.raw (h : Legal M p) : Raw M p := (ZFSet.mem_sep.mp h).2
private theorem Legal.fin (h : Legal M p) : p ∈ finSubsetsIn M (facts (H M)) :=
  (ZFSet.mem_sep.mp h).1
private theorem Legal.mem (h : Legal M p) : p ∈ M := trans conditions_mem h
private theorem Legal.finite (h : Legal M p) : {x | x ∈ p}.Finite :=
  finite_of_mem_finSubsetsIn (fm hm) h.fin

private theorem Legal.sf (h : Legal M p) : {x | x ∈ supp p}.Finite := by
  have hf := finite_dom h.finite
  refine ((finite_dom hf).union (hf.image snd)).subset fun x hx ↦ ?_
  rcases ZFSet.mem_union.mp hx with e | e
  · exact .inl e
  obtain ⟨a, ha⟩ := mem_ran.mp e
  exact .inr ⟨_, ha, snd_pair⟩

private theorem Legal.sh (h : Legal M p) : supp p ⊆ H M := by
  have sub := subset_of_mem_finSubsetsIn (fm hm) h.fin
  intro x hx
  rcases ZFSet.mem_union.mp hx with e | e
  · obtain ⟨y, hy⟩ := mem_dom.mp e
    obtain ⟨z, hz⟩ := mem_dom.mp hy
    exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (sub hz)).1).1
  obtain ⟨y, hy⟩ := mem_ran.mp e
  obtain ⟨z, hz⟩ := mem_dom.mp hy
  exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (sub hz)).1).2

private theorem coords (h : P₂ (P₂ x y) z ∈ p) : x ∈ supp p ∧ y ∈ supp p :=
  ⟨ZFSet.mem_union.mpr (.inl (mem_dom.mpr ⟨_, mem_dom.mpr ⟨_, h⟩⟩)),
    ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨_, mem_dom.mpr ⟨_, h⟩⟩))⟩

private theorem Says.mono (h : Says p t x) (s : p ⊆ q) : Says q t x :=
  h.imp fun _ e ↦ ⟨e.1, fun _ a ↦ s (e.2 a)⟩

private def Agree (p q : Z) :=
  ∀ x ∈ supp p, x ∈ supp q → ∀ y ∈ supp p, y ∈ supp q →
    ∀ z ∈ ×ₛ Ω Ω, P₂ (P₂ x y) z ∈ p ↔ P₂ (P₂ x y) z ∈ q

private theorem Agree.flip (h : Agree p q) : Agree q p :=
  fun _ hx hx' _ hy hy' _ hz ↦ (h _ hx' hx _ hy' hy _ hz).symm

private theorem Agree.read (h : Agree p q) (hx : x ∈ supp p) (hy : y ∈ supp p)
    (hz : z ∈ ×ₛ Ω Ω) (a : P₂ (P₂ x y) z ∈ p ∨ P₂ (P₂ x y) z ∈ q) :
    P₂ (P₂ x y) z ∈ p := by
  rcases a with e | e
  · exact e
  exact (h _ hx (coords e).1 _ hy (coords e).2 _ hz).mpr e
private theorem left_sub (p q : Z) : p ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
private theorem right_sub (p q : Z) : q ⊆ p ∪ q := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)

private theorem merge (h : Legal M p) (h' : Legal M q) (a : Agree p q) :
    Legal M (p ∪ q) := by
  refine ZFSet.mem_sep.mpr ⟨union_mem_finSubsetsIn (fm hm) h.fin h'.fin, ?_, ?_, ?_⟩
  · intro x hx n hn e f
    have hn' := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1, hn⟩
    rcases ZFSet.mem_union.mp e with e | e
    · exact h.raw.1 _ hx _ hn e (a.read (coords e).1 (coords e).2 hn' (ZFSet.mem_union.mp f))
    exact h'.raw.1 _ hx _ hn e
      (a.flip.read (coords e).1 (coords e).2 hn' (ZFSet.mem_union.mp f).symm)
  · intro t ht x hx k hk e
    rcases ZFSet.mem_union.mp e with e | e
    · exact (h.raw.2.1 _ ht _ hx _ hk e).mono (left_sub _ _)
    exact (h'.raw.2.1 _ ht _ hx _ hk e).mono (right_sub _ _)
  intro t ht x hx n hn e k hk f
  have hn' := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2, hn⟩
  rcases ZFSet.mem_union.mp f with f | f
  · exact left_sub _ _ (h.raw.2.2 _ ht _ hx _ hn
      (a.read (coords f).1 (coords f).1 hn' (ZFSet.mem_union.mp e)) _ hk f)
  exact right_sub _ _ (h'.raw.2.2 _ ht _ hx _ hn
    (a.flip.read (coords f).1 (coords f).1 hn' (ZFSet.mem_union.mp e).symm) _ hk f)

private theorem Legal.trace (h : Legal M p) (hr : S ∈ M) :
    p ∩ facts S ∈ finSubsetsIn M (facts S) :=
  mem_finSubsetsIn_of_finite (fm hr) (h.finite.subset fun _ e ↦ (ZFSet.mem_inter.mp e).1)
    fun _ e ↦ (ZFSet.mem_inter.mp e).2

private theorem agree_of_trace (hs : supp p ∩ supp q ⊆ S)
    (eq : p ∩ facts S = q ∩ facts S) : Agree p q := by
  intro x hx hx' y hy hy' z hz
  have h : P₂ (P₂ x y) z ∈ facts S := ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hs (ZFSet.mem_inter.mpr ⟨hx, hx'⟩),
      hs (ZFSet.mem_inter.mpr ⟨hy, hy'⟩)⟩, hz⟩
  exact ⟨fun e ↦ (ZFSet.mem_inter.mp (show P₂ (P₂ x y) z ∈ q ∩ facts S from
    eq ▸ ZFSet.mem_inter.mpr ⟨e, h⟩)).1,
    fun e ↦ (ZFSet.mem_inter.mp (show P₂ (P₂ x y) z ∈ p ∩ facts S from
      eq.symm ▸ ZFSet.mem_inter.mpr ⟨e, h⟩)).1⟩

private theorem facts_cnt (hr : S ∈ M) (hc : IsCountableIn M S) :
    IsCountableIn M (finSubsetsIn M (facts S)) :=
  isCountableIn_finSubsetsIn (fm hr) (isCountableIn_prod (prod_mem hr hr)
    (prod_mem omega_mem omega_mem) (isCountableIn_prod hr hr hc hc)
    (isCountableIn_prod omega_mem omega_mem isCountableIn_omega isCountableIn_omega))

private theorem ccc : HasCCC M (poset M) := by
  intro A ha ant
  by_contra hu
  have leg (p) (h : p ∈ A) : Legal M p := ant.1 h
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable ha (finSubsetsIn_mem hm)
    (P := fun p r ↦ r = supp p) (by unfold supp; zfdef)
    fun p h ↦ ⟨_, mem_finSubsetsIn_of_finite hm (leg _ h).sf (leg _ h).sh, rfl⟩
  obtain ⟨B, hb, hba, hbig, R, hr, hfr, -, hd⟩ := exists_uncountable_delta_subset ha hm hf hu hff
  have hc := facts_cnt hr (isCountableIn_of_isFiniteIn hr hfr)
  refine hbig (hasInjectionIn_trans hb (finSubsetsIn_mem (fm hr)) omega_mem
    (hasInjectionIn_of_selector hb (finSubsetsIn_mem (fm hr))
      (P := fun p u ↦ u = p ∩ facts R) (by have := fm hr; zfdef)
      (fun _ h ↦ ⟨_, (leg _ (hba h)).trace hr, rfl⟩) ?_) hc)
  intro p hp q hq u _ ep eq
  by_contra ne
  have hs := hd p hp q hq ne
  rw [he _ (hba hp), he _ (hba hq)] at hs
  have a := leg _ (hba hp)
  have b := leg _ (hba hq)
  have g := merge a b (agree_of_trace (fun _ e ↦ hs ▸ e) (ep.symm.trans eq))
  exact ant.2 _ (hba hp) _ (hba hq) ne ⟨_, g, le.mpr ⟨g, a, left_sub p q⟩,
    le.mpr ⟨g, b, right_sub p q⟩⟩

private theorem Legal.inH (h : Legal M p) : p ∈ H M := by
  refine hc h.mem ?_ (isCountableIn_of_isFiniteIn h.mem (isFiniteIn_of_finite h.mem h.finite))
  intro z hz
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (subset_of_mem_finSubsetsIn (fm hm) h.fin hz)
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨c, hc', d, hd, rfl⟩ := ZFSet.mem_prod.mp hy
  exact hp (hp ha hb) (hp (hn hc') (hn hd))

private theorem vh (h : x ∈ aleph1In M) : x ∈ H M :=
  hv (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In h)

private theorem ij {i j : ℕ} (h : mark x y i n = mark a b j k) : i = j :=
  zfNat_injective (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2).1

private theorem dif {i j : ℕ} (h : i ≠ j) : mark x y i n ≠ mark a b j k :=
  fun e ↦ h (ij e)

private theorem mark_mem (i : ℕ) (hx : x ∈ H M) (hy : y ∈ H M) (hn : n ∈ Ω) :
    mark x y i n ∈ facts (H M) :=
  ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩,
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hn⟩⟩

private theorem ins (x p : Z) : p ⊆ insert x p := fun _ e ↦ ZFSet.mem_insert_iff.mpr (.inr e)

private theorem Legal.bound (h : Legal M p) (hk : k ∈ Ω) :
    ∃ n ∈ Ω, k ∈ n ∧ ∀ a b i l, l ∈ Ω → mark a b i l ∈ p → l ∈ n := by
  let S := {n : Z | n ∈ Ω ∧ ∃ a b i, mark a b i n ∈ p}
  have hs : S.Finite := by
    refine (h.finite.image (fun z ↦ snd (snd z))).subset ?_
    rintro n ⟨_, a, b, i, e⟩
    exact ⟨_, e, by simp [mark]⟩
  obtain ⟨n, hn, he⟩ := exists_omega_bound_finite (hs.insert k) (by
    rintro _ (rfl | e)
    exacts [hk, e.1])
  exact ⟨n, hn, he _ (Set.mem_insert _ _), fun _ _ _ _ hl e ↦
    he _ (Set.mem_insert_of_mem _ ⟨hl, _, _, _, e⟩)⟩

private theorem add_cut (h : Legal M p) (ht : t ∈ H M) (hx : x ∈ H M) (w : Says p t x) :
    ∃ k ∈ Ω, Legal M (insert (cut t x k) p) := by
  obtain ⟨k, hk, -, he⟩ := h.bound ZFSet.omega_zero
  refine ⟨k, hk, ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn (fm hm)
    (mark_mem 3 ht hx hk) h.fin, ?_, ?_, ?_⟩⟩
  · intro a ha n hn e f
    exact h.raw.1 _ ha _ hn ((ZFSet.mem_insert_iff.mp e).resolve_left (dif (by decide)))
      ((ZFSet.mem_insert_iff.mp f).resolve_left (dif (by decide)))
  · intro u hu a ha l hl e
    rcases ZFSet.mem_insert_iff.mp e with g | g
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp g).1
      exact w.mono (ins _ _)
    exact (h.raw.2.1 _ hu _ ha _ hl g).mono (ins _ _)
  intro u hu a ha n hn e l hl f
  have g := (ZFSet.mem_insert_iff.mp e).resolve_left (dif (by decide))
  rcases ZFSet.mem_insert_iff.mp f with f | f
  · have el : l = k := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp f).2).2
    subst l
    exact (ZFSet.mem_irrefl _ ((isOrdinal_omega.mem hk).isTransitive _ (he _ _ _ _ hn g) hl)).elim
  exact ins _ _ (h.raw.2.2 _ hu _ ha _ hn g _ hl f)

private theorem add_no (h : Legal M p) (hx : x ∈ H M) (hn : n ∈ Ω) (w : yes x n ∉ p) :
    Legal M (insert (no x n) p) := by
  refine ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn (fm hm)
    (mark_mem 1 hx hx hn) h.fin, ?_, ?_, ?_⟩
  · intro a ha l hl e f
    have g := (ZFSet.mem_insert_iff.mp e).resolve_left (dif (by decide))
    rcases ZFSet.mem_insert_iff.mp f with f | f
    · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp f).1
      have el : l = n := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp f).2).2
      exact w (el ▸ g)
    exact h.raw.1 _ ha _ hl g f
  · intro u hu a ha l hl e
    exact (h.raw.2.1 _ hu _ ha _ hl
      ((ZFSet.mem_insert_iff.mp e).resolve_left (dif (by decide)))).mono (ins _ _)
  intro u hu a ha l hl e i hi f
  exact ins _ _ (h.raw.2.2 _ hu _ ha _ hl
    ((ZFSet.mem_insert_iff.mp e).resolve_left (dif (by decide))) _ hi
    ((ZFSet.mem_insert_iff.mp f).resolve_left (dif (by decide))))

private theorem add_ban (h : Legal M p) (ht : t ∈ H M) (hx : x ∈ H M) (hk : k ∈ Ω)
    (w : ∀ j ∈ Ω, cut t x j ∉ p) :
    ∃ q, Legal M q ∧ p ⊆ q ∧ ∃ n ∈ Ω, k ∈ n ∧ yes x n ∈ q ∧ ban t n ∈ q := by
  obtain ⟨n, hn, hkn, he⟩ := h.bound hk
  have fresh {a b : Z} {i : ℕ} : mark a b i n ∉ p := fun e ↦ ZFSet.mem_irrefl _ (he _ _ _ _ hn e)
  let s := ZFSet.sep (fun z ↦ ∃ a ∈ supp p, a ≠ x ∧ z = no a n) (facts (H M))
  have hs : s ∈ finSubsetsIn M (facts (H M)) := by
    refine mem_finSubsetsIn_of_finite (fm hm) ((h.sf.image (fun a ↦ no a n)).subset ?_)
      ZFSet.sep_subset
    intro z hz
    obtain ⟨_, a, ha, _, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨a, ha, rfl⟩
  let q := insert (yes x n) (insert (ban t n) (p ∪ s))
  have sub : p ⊆ q := fun _ e ↦ ins _ _ (ins _ _ (left_sub _ _ e))
  have dec {a b : Z} {i : ℕ} {l : Z} (e : mark a b i l ∈ q) :
      mark a b i l = yes x n ∨ mark a b i l = ban t n ∨ mark a b i l ∈ p ∨
        ∃ u ∈ supp p, u ≠ x ∧ mark a b i l = no u n := by
    simp only [q, ZFSet.mem_insert_iff, ZFSet.mem_union] at e
    exact e.imp_right fun e ↦ e.imp_right fun e ↦ e.imp_right fun g ↦ (ZFSet.mem_sep.mp g).2
  have old {u a j} (e : cut u a j ∈ q) : cut u a j ∈ p := by
    rcases dec e with f | f | f | ⟨_, _, _, f⟩
    · exact (dif (by decide) f).elim
    · exact (dif (by decide) f).elim
    · exact f
    exact (dif (by decide) f).elim
  refine ⟨q, ZFSet.mem_sep.mpr ⟨insert_mem_finSubsetsIn (fm hm) (mark_mem 0 hx hx hn)
    (insert_mem_finSubsetsIn (fm hm) (mark_mem 2 ht ht hn)
      (union_mem_finSubsetsIn (fm hm) h.fin hs)), ?_, ?_, ?_⟩,
      sub, n, hn, hkn, ZFSet.mem_insert _ _,
        ins _ _ (ZFSet.mem_insert _ _)⟩
  · intro a ha l hl e f
    have ey : yes a l = yes x n ∨ yes a l ∈ p := by
      rcases dec e with e | e | e | ⟨_, _, _, e⟩
      · exact .inl e
      · exact (dif (by decide) e).elim
      · exact .inr e
      exact (dif (by decide) e).elim
    rcases dec f with f | f | f | ⟨u, _, ne, f⟩
    · exact dif (by decide) f
    · exact dif (by decide) f
    · rcases ey with e | e
      · have el : l = n := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).2).2
        subst l
        exact fresh f
      exact h.raw.1 _ ha _ hl e f
    have el : l = n := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp f).2).2
    subst l
    have e := ey.resolve_right fresh
    exact ne (((ZFSet.pair_inj.mp (ZFSet.pair_inj.mp f).1).1).symm.trans
      (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).1).1)
  · exact fun _ hu _ ha _ hl e ↦ (h.raw.2.1 _ hu _ ha _ hl (old e)).mono sub
  intro u hu a ha l hl e j hj f
  have g := old f
  rcases dec e with e | e | e | ⟨_, _, _, e⟩
  · exact (dif (by decide) e).elim
  · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).1
    have el : l = n := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp e).2).2
    subst l
    have ne : a ≠ x := fun e ↦ w j (isOrdinal_omega.isTransitive _ hn hj) (e ▸ g)
    exact ins _ _ (ins _ _ (right_sub _ _ (ZFSet.mem_sep.mpr
      ⟨mark_mem 1 ha ha hn, a, (coords g).2, ne, rfl⟩)))
  · exact sub (h.raw.2.2 _ hu _ ha _ hl e _ hj g)
  exact (dif (by decide) e).elim

/-! ### Reflection of a single coordinate -/

open PPointLimit

variable {K θ D : Z}

private theorem coords_in (m : Model M θ K) (h : Legal M p) (hp : p ∈ K) :
    supp p ⊆ K := by
  have sub := m.countable_subset hp
    (isCountableIn_of_isFiniteIn h.mem (isFiniteIn_of_finite h.mem h.finite))
  intro x hx
  rcases ZFSet.mem_union.mp hx with e | e
  · obtain ⟨y, hy⟩ := mem_dom.mp e
    obtain ⟨z, hz⟩ := mem_dom.mp hy
    exact (m.unpair (m.unpair (sub hz)).1).1
  obtain ⟨y, hy⟩ := mem_ran.mp e
  obtain ⟨z, hz⟩ := mem_dom.mp hy
  exact (m.unpair (m.unpair (sub hz)).1).2

private structure Copy (K p x q c : Z) : Prop where
  agree : Agree p q
  bits : ∀ i n, n ∈ Ω → mark x x i n ∈ p → mark c c i n ∈ q
  cuts : ∀ t ∈ K, ∀ k ∈ Ω, cut t x k ∈ p → cut t c k ∈ q

/- A key records a finite set R of coordinates, the restriction of the condition to
R, the entries on the diagonal at the distinguished coordinate, and the promises
there for indices in R. The table relates these data to all realizations. -/
private def keys (M : Set Z) [TransitiveModel M] :=
  ×ₛ (finSubsetsIn M (H M)) (×ₛ (finSubsetsIn M (facts (H M)))
    (×ₛ (finSubsetsIn M (×ₛ Ω Ω)) (finSubsetsIn M (×ₛ (H M) Ω))))

private def vals (M : Set Z) [TransitiveModel M] := ×ₛ (conditions M) (aleph1In M)

private def relation (M : Set Z) [TransitiveModel M] (u v : Z) :=
  ∃ R ∈ finSubsetsIn M (H M), ∃ D ∈ finSubsetsIn M (facts (H M)),
    ∃ A ∈ finSubsetsIn M (×ₛ Ω Ω), ∃ J ∈ finSubsetsIn M (×ₛ (H M) Ω),
      u = P₂ R (P₂ D (P₂ A J)) ∧ ∃ p ∈ conditions M, ∃ x ∈ aleph1In M,
      v = P₂ p x ∧
      (∀ a ∈ R, ∀ b ∈ R, ∀ z ∈ ×ₛ Ω Ω, P₂ (P₂ a b) z ∈ p ↔ P₂ (P₂ a b) z ∈ D) ∧
      (∀ z ∈ A, P₂ (P₂ x x) z ∈ p) ∧
      ∀ t ∈ R, ∀ k ∈ Ω, P₂ t k ∈ J → cut t x k ∈ p

private def table (M : Set Z) [TransitiveModel M] :=
  ZFSet.pairSep (relation M) (keys M) (vals M)

private theorem vm : vals M ∈ M := prod_mem conditions_mem aleph1In_mem

private theorem tm : table M ∈ M := by
  have h₁ := finSubsetsIn_mem (hm (M := M))
  have h₂ := finSubsetsIn_mem (fm (hm (M := M)))
  have h₃ := finSubsetsIn_mem (prod_mem (omega_mem (M := M)) omega_mem)
  have h₄ := finSubsetsIn_mem (prod_mem (hm (M := M)) omega_mem)
  have h₅ := conditions_mem (M := M)
  have h₆ := trans (omega_mem (M := M)) (zfNat_mem_omega 3)
  refine pairSep_mem ?_ (prod_mem h₁ (prod_mem h₂ (prod_mem h₃ h₄))) vm
  unfold relation cut mark
  zfdef

private theorem reflect (m : Model M θ K) (ht : table M ∈ K) (hv : vals M ∈ K)
    (h : Legal M p) (hx : x ∈ aleph1In M) :
    ∃ q ∈ K, Legal M q ∧ ∃ c ∈ K, c ∈ aleph1In M ∧ Copy K p x q c := by
  let R := supp p ∩ K
  let D := p ∩ facts R
  let A := ZFSet.sep (fun z ↦ P₂ (P₂ x x) z ∈ p) (×ₛ Ω Ω)
  let J := ZFSet.sep (fun z ↦ ∃ t ∈ R, ∃ k ∈ Ω, z = P₂ t k ∧ cut t x k ∈ p) (×ₛ (H M) Ω)
  have o := m.countable_subset (m.omega_mem ht) isCountableIn_omega
  have rf : {z | z ∈ R}.Finite := h.sf.subset fun _ e ↦ (ZFSet.mem_inter.mp e).1
  have rs : R ⊆ H M := fun _ e ↦ h.sh (ZFSet.mem_inter.mp e).1
  have rk : R ⊆ K := fun _ e ↦ (ZFSet.mem_inter.mp e).2
  have df : {z | z ∈ D}.Finite := h.finite.subset fun _ e ↦ (ZFSet.mem_inter.mp e).1
  have af : {z | z ∈ A}.Finite := (h.finite.image snd).subset fun _ e ↦
    ⟨_, (ZFSet.mem_sep.mp e).2, snd_pair⟩
  have jf : {z | z ∈ J}.Finite := by
    refine (h.finite.image (fun z ↦ P₂ (FarRelationRows.fst (FarRelationRows.fst z))
      (snd (snd z)))).subset ?_
    intro z hz
    obtain ⟨_, t, _, k, _, rfl, e⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, e, by simp [cut, mark]⟩
  have r := mem_finSubsetsIn_of_finite hm rf rs
  have d := mem_finSubsetsIn_of_finite (fm hm) df (show D ⊆ facts (H M) from
    fun _ e ↦ subset_of_mem_finSubsetsIn (fm hm) h.fin (ZFSet.mem_inter.mp e).1)
  have a := mem_finSubsetsIn_of_finite (prod_mem (omega_mem (M := M)) omega_mem) af
    (show A ⊆ ×ₛ Ω Ω from ZFSet.sep_subset)
  have j := mem_finSubsetsIn_of_finite (prod_mem (hm (M := M)) omega_mem) jf
    (show J ⊆ ×ₛ (H M) Ω from ZFSet.sep_subset)
  let key := P₂ R (P₂ D (P₂ A J))
  have keyK : key ∈ K := by
    refine m.pair (m.finite_mem ht rf fun _ e ↦ rk e)
      (m.pair (m.finite_mem ht df ?_) (m.pair (m.finite_mem ht af ?_) (m.finite_mem ht jf ?_)))
    · intro z hz
      obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_inter.mp hz).2
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain ⟨i, hi, l, hl, rfl⟩ := ZFSet.mem_prod.mp hv
      exact m.pair (m.pair (rk hx) (rk hy)) (m.pair (o hi) (o hl))
    · intro z hz
      obtain ⟨i, hi, l, hl, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact m.pair (o hi) (o hl)
    intro z hz
    obtain ⟨_, t, ht, k, hk, rfl, -⟩ := ZFSet.mem_sep.mp hz
    exact m.pair (rk ht) (o hk)
  have rel : relation M key (P₂ p x) := by
    refine ⟨R, r, D, d, A, a, J, j, rfl, p, h, x, hx, rfl, ?_, fun _ e ↦ (ZFSet.mem_sep.mp e).2, ?_⟩
    · exact fun _ ha _ hb _ hz ↦ ⟨fun e ↦ ZFSet.mem_inter.mpr ⟨e, ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hz⟩⟩, fun e ↦ (ZFSet.mem_inter.mp e).1⟩
    intro t _ k _ e
    obtain ⟨_, u, _, l, _, eq, g⟩ := ZFSet.mem_sep.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
    exact g
  have km : key ∈ keys M := ZFSet.pair_mem_prod.mpr ⟨r, ZFSet.pair_mem_prod.mpr
    ⟨d, ZFSet.pair_mem_prod.mpr ⟨a, j⟩⟩⟩
  have ve : P₂ p x ∈ vals M := ZFSet.pair_mem_prod.mpr ⟨h, hx⟩
  obtain ⟨z, hz, e⟩ := m.pick (m.section_mem hv ht keyK)
    ⟨_, ZFSet.mem_sep.mpr ⟨ve, ZFSet.mem_pairSep.mpr ⟨_, km, _, ve, rfl, rel⟩⟩⟩
  obtain ⟨k, _, v, _, eq, g⟩ := ZFSet.mem_pairSep.mp (ZFSet.mem_sep.mp e).2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
  obtain ⟨R', _, D', _, A', _, J', _, ekey, q, hq, c, hc, rfl, he, ha, hj⟩ := g
  obtain ⟨er, ed⟩ := ZFSet.pair_inj.mp ekey
  obtain ⟨ed, ea⟩ := ZFSet.pair_inj.mp ed
  obtain ⟨ea, ej⟩ := ZFSet.pair_inj.mp ea
  subst R' D' A' J'
  obtain ⟨qk, ck⟩ := m.unpair hz
  have sub := coords_in m hq qk
  refine ⟨q, qk, hq, c, ck, hc, ?_, ?_, ?_⟩
  · intro u hu hu' v hv hv' z hz
    have uR : u ∈ R := ZFSet.mem_inter.mpr ⟨hu, sub hu'⟩
    have vR : v ∈ R := ZFSet.mem_inter.mpr ⟨hv, sub hv'⟩
    rw [he u uR v vR z hz]
    exact ⟨fun e ↦ ZFSet.mem_inter.mpr ⟨e, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨uR, vR⟩, hz⟩⟩, fun e ↦ (ZFSet.mem_inter.mp e).1⟩
  · exact fun i _ hn e ↦ ha _ (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hn⟩, e⟩)
  intro t ht k hk e
  have tr : t ∈ R := ZFSet.mem_inter.mpr ⟨(coords e).1, ht⟩
  exact hj _ tr _ hk (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨rs tr, hk⟩, t, tr, k, hk, rfl, e⟩)

private def Fits (p x n s : Z) :=
  ∀ i ∈ n, (i ∈ s → yes x i ∈ p) ∧ (i ∉ s → no x i ∈ p)

private theorem Fits.mono (h : Fits p x n a) (sub : p ⊆ q) : Fits q x n a :=
  fun _ hi ↦ ⟨fun e ↦ sub ((h _ hi).1 e), fun e ↦ sub ((h _ hi).2 e)⟩

variable {w : Z}

/- In the common extension u, the pair (c,y) passes a test by means of a witness w
from the elementary submodel. Retain p and w, and copy the bits at c to x.
A ban from w at a promise from p on x is respected because the promise was
copied to c, while w has no promises at x itself. -/
private theorem mirror (m : Model M θ K) (hx : x ∈ H M) (hy : y ∈ H M)
    (hn : n ∈ Ω) (nx : x ∉ K) (ne : y ≠ x)
    (h : Legal M p) (g : Copy K p x q c) (hc : c ∈ H M) (hw : Legal M w) (wk : w ∈ K)
    (hu : Legal M u) (pu : p ⊆ u) (qu : q ⊆ u) (wu : w ⊆ u)
    (ha : Fits u c n a) (hb : Fits u y n b) :
    ∃ r, Legal M r ∧ p ⊆ r ∧ w ⊆ r ∧ Fits r x n a ∧ Fits r y n b := by
  let B (z : Z) := ∃ l ∈ Ω, ∃ i : ℕ, (i = 0 ∨ i = 1) ∧
    ((z = mark x x i l ∧ mark c c i l ∈ u) ∨ (∃ v, v ≠ x ∧ z = mark v v i l ∧ mark v v i l ∈ u))
  let r := ZFSet.sep (fun z ↦ z ∈ p ∨ z ∈ w ∨ B z) (facts (H M))
  have fin : {z | z ∈ r}.Finite := by
    refine (h.finite.union (hw.finite.union ((hu.finite.image
      (fun z ↦ P₂ (P₂ x x) (snd z))).union hu.finite))).subset ?_
    intro z hz
    rcases (ZFSet.mem_sep.mp hz).2 with e | e | ⟨_, _, _, _, ⟨rfl, e⟩ | ⟨_, _, rfl, e⟩⟩
    · exact .inl e
    · exact .inr (.inl e)
    · exact .inr (.inr (.inl ⟨_, e, by simp [mark]⟩))
    exact .inr (.inr (.inr e))
  have pr : p ⊆ r := fun _ e ↦ ZFSet.mem_sep.mpr
    ⟨subset_of_mem_finSubsetsIn (fm hm) h.fin e, .inl e⟩
  have wr : w ⊆ r := fun _ e ↦ ZFSet.mem_sep.mpr
    ⟨subset_of_mem_finSubsetsIn (fm hm) hw.fin e, .inr (.inl e)⟩
  have old {v z i l} (hi : 1 < i) (e : mark v z i l ∈ r) :
      mark v z i l ∈ p ∨ mark v z i l ∈ w := by
    rcases (ZFSet.mem_sep.mp e).2 with f | f | ⟨_, _, j, hj, ⟨eq, _⟩ | ⟨_, _, eq, _⟩⟩
    · exact .inl f
    · exact .inr f
    · have := ij eq
      omega
    have := ij eq
    omega
  have back {v i l} (e : mark v v i l ∈ r) (hl : l ∈ Ω) :
      (v = x → mark c c i l ∈ u) ∧ (v ≠ x → mark v v i l ∈ u) := by
    rcases (ZFSet.mem_sep.mp e).2 with f | f | ⟨_, _, _, _, ⟨eq, f⟩ | ⟨_, en, eq, f⟩⟩
    · exact ⟨fun e ↦ qu (g.bits i l hl (e ▸ f)), fun _ ↦ pu f⟩
    · exact ⟨fun e ↦ (nx (e ▸ coords_in m hw wk (coords f).1)).elim, fun _ ↦ wu f⟩
    · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).1
      obtain rfl := ij eq
      obtain rfl := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).2).2
      exact ⟨fun _ ↦ f, fun e ↦ (e rfl).elim⟩
    have ev := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp eq).1).1
    exact ⟨fun e ↦ (en (ev.symm.trans e)).elim, fun _ ↦ eq.symm ▸ f⟩
  have cx {i l} (hi : i = 0 ∨ i = 1) (hl : l ∈ Ω) (e : mark c c i l ∈ u) :
      mark x x i l ∈ r := ZFSet.mem_sep.mpr ⟨mark_mem _ hx hx hl, .inr (.inr
        ⟨l, hl, i, hi, .inl ⟨rfl, e⟩⟩)⟩
  have cy {i l} (hi : i = 0 ∨ i = 1) (hl : l ∈ Ω) (e : mark y y i l ∈ u) :
      mark y y i l ∈ r := ZFSet.mem_sep.mpr ⟨mark_mem _ hy hy hl, .inr (.inr
        ⟨l, hl, i, hi, .inr ⟨y, ne, rfl, e⟩⟩)⟩
  refine ⟨r, ZFSet.mem_sep.mpr ⟨mem_finSubsetsIn_of_finite (fm hm) fin ZFSet.sep_subset,
    ?_, ?_, ?_⟩, pr, wr, ?_, ?_⟩
  · intro v hv l hl e f
    by_cases eq : v = x
    · exact hu.raw.1 _ hc _ hl ((back e hl).1 eq) ((back f hl).1 eq)
    exact hu.raw.1 _ hv _ hl ((back e hl).2 eq) ((back f hl).2 eq)
  · intro t ht v hv l hl e
    rcases old (by decide) e with f | f
    · exact (h.raw.2.1 _ ht _ hv _ hl f).mono pr
    exact (hw.raw.2.1 _ ht _ hv _ hl f).mono wr
  · intro t ht v hv l hl e i hi f
    rcases old (by decide) f with fc | fc
    · rcases old (by decide) e with ec | ec
      · exact pr (h.raw.2.2 _ ht _ hv _ hl ec _ hi fc)
      by_cases eq : v = x
      · subst v
        exact cx (.inr rfl) hl (hu.raw.2.2 _ ht _ hc _ hl (wu ec) _ hi
          (qu (g.cuts _ (coords_in m hw wk (coords ec).1) _
            (isOrdinal_omega.isTransitive _ hl hi) fc)))
      have en := hu.raw.2.2 _ ht _ hv _ hl (wu ec) _ hi (pu fc)
      refine ZFSet.mem_sep.mpr ⟨mark_mem _ hv hv hl, ?_⟩
      -- The common negative may be at a third vertex.
      exact .inr (.inr ⟨l, hl, 1, .inr rfl, .inr ⟨v, eq, rfl, en⟩⟩)
    rcases old (by decide) e with ec | ec
    · have en := hu.raw.2.2 _ ht _ hv _ hl (pu ec) _ hi (wu fc)
      have eq : v ≠ x := fun e ↦ nx (e ▸ coords_in m hw wk (coords fc).2)
      exact ZFSet.mem_sep.mpr ⟨mark_mem _ hv hv hl, .inr (.inr
        ⟨l, hl, 1, .inr rfl, .inr ⟨v, eq, rfl, en⟩⟩)⟩
    exact wr (hw.raw.2.2 _ ht _ hv _ hl ec _ hi fc)
  · intro i hi
    have ho := isOrdinal_omega.isTransitive _ hn hi
    exact ⟨fun e ↦ cx (.inl rfl) ho ((ha _ hi).1 e), fun e ↦ cx (.inr rfl) ho ((ha _ hi).2 e)⟩
  intro i hi
  have ho := isOrdinal_omega.isTransitive _ hn hi
  exact ⟨fun e ↦ cy (.inl rfl) ho ((hb _ hi).1 e), fun e ↦ cy (.inr rfl) ho ((hb _ hi).2 e)⟩

/-! ### Generic sets and the separating tests -/

variable {N : CTM.{0}} {G : Set Z} {L F W : Z}

private def Separated (L F D X : Z) :=
  ∀ x ∈ X, x ∈ F ↔ ∃ k ∈ Ω, ∀ n ∈ Ω, k ∈ n → n ∈ D → P₂ x n ∉ L

private abbrev fin (M : Set Z) [TransitiveModel M] := finSubsetsIn M Ω

private def Wins (M : Set Z) [TransitiveModel M] (L W x y k : Z) :=
  ∃ n ∈ Ω, k ∈ n ∧ ∃ a ∈ fin M, ∃ b ∈ fin M, P₂ n (P₂ a b) ∈ W ∧
    (∀ i ∈ n, i ∈ a ↔ P₂ x i ∈ L) ∧ (∀ i ∈ n, i ∈ b ↔ P₂ y i ∈ L)

private def Claim (M : Set Z) [TransitiveModel M] :=
  ∃ L ∈ M, (∀ F ∈ M, ∃ D ∈ M, Separated L F D (aleph1In M)) ∧
    ∀ W ∈ M, (∀ x ∈ aleph1In M, ∀ y ∈ aleph1In M, x ∈ y → ∀ k ∈ Ω, Wins M L W x y k) →
      ∃ x ∈ aleph1In M, ∃ y ∈ aleph1In M, y ∈ x ∧ ∀ k ∈ Ω, Wins M L W x y k

private theorem sentence :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ (M : Set Z) [TransitiveModel M]
      (ρ : ℕ → Z), (∀ i, ρ i ∈ M) → (Realize M φ ρ ↔ Claim M) := by
  unfold Claim Separated Wins fin
  zf_sentence

private theorem name_small
    (h : t ∈ funsIn M (aleph1In M) (antichainsIn M (poset M))) : t ∈ H M := by
  have hX := aleph1In_mem (M := M)
  obtain ⟨ht, hf⟩ := (mem_funsIn hX (antichainsIn_mem _)).mp h
  have hf' := isFunction_of_isFunc hf
  refine hs ht ?_ (hasInjectionIn_trans ht hX aleph2In_mem
    (hasInjectionIn_of_selector ht hX (P := fun z x ↦ z = P₂ x (apply t x)) (by zfdef)
      (fun z hz ↦ ?_) (fun _ _ _ _ _ _ e e' ↦ e.trans e'.symm))
    (hasInjectionIn_of_subset hX (isOrdinal_aleph2In.subset_of_mem aleph1In_mem_aleph2In)))
  · intro z hz
    obtain ⟨x, hx, A, ha, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨hm', hant⟩ := (mem_antichainsIn (poset M)).mp ha
    exact hp (vh hx) (hc hm' (fun _ h ↦ Legal.inH (hant.1 h)) (ccc _ hm' hant))
  obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ⟨x, hx, congrArg _ (apply_eq_of_mem hf' hz).symm⟩

private def Branches (M : Set Z) [TransitiveModel M] (L : Z) (G : Set Z) :=
  ∀ x ∈ aleph1In M, ∀ n ∈ Ω, P₂ x n ∈ L ↔ ∃ p ∈ G, yes x n ∈ p

private theorem branches (hg : IsGeneric (poset N.carrier) G) :
    ∃ L ∈ (N.extend _ hg).carrier, Branches N.carrier L G := by
  let E := (N.extend _ hg).carrier
  let A := genericSet (poset N.carrier) G
  have ha : A ∈ E := genericSet_mem_genericExtension _ hg.toIsFilter
  have hw : aleph1In N.carrier ∈ E := subset_genericExtension _ hg.one_mem aleph1In_mem
  refine ⟨ZFSet.pairSep (fun x n ↦ ∃ p ∈ A, yes x n ∈ p) (aleph1In N.carrier) Ω,
    pairSep_mem (by unfold yes mark; zfdef) hw omega_mem, fun x hx n hn ↦ ?_⟩
  simp only [pair_mem_pairSep, hx, hn, true_and, A, mem_genericSet hg.subset]

private theorem separated (hg : IsGeneric (poset N.carrier) G) (hl : Branches N.carrier L G)
    (hf : F ∈ (N.extend _ hg).carrier) :
    ∃ D ∈ (N.extend _ hg).carrier, Separated L F D (aleph1In N.carrier) := by
  let E := (N.extend _ hg).carrier
  let A := genericSet (poset N.carrier) G
  have sub : N.carrier ⊆ E := subset_genericExtension _ hg.one_mem
  have ha : A ∈ E := genericSet_mem_genericExtension _ hg.toIsFilter
  have hw := aleph1In_mem (M := N.carrier)
  obtain ⟨τ, hτ, hτn, rfl⟩ := hf
  obtain ⟨t, ht, -, hr⟩ := ccc_nice_antichain_map N (poset N.carrier) hw hτ hτn
  have htf := ((mem_funsIn hw (antichainsIn_mem _)).mp ht).2
  have htag := name_small ht
  have htM := trans hm htag
  have htE := sub htM
  have h₂ := trans (omega_mem (M := E)) (zfNat_mem_omega 2)
  have h₂' := trans (omega_mem (M := N.carrier)) (zfNat_mem_omega 2)
  have h₃ := trans (omega_mem (M := N.carrier)) (zfNat_mem_omega 3)
  refine ⟨ZFSet.sep (fun n ↦ ∃ p ∈ A, ban t n ∈ p) Ω,
    sep_mem_of_definable (by unfold ban mark; zfdef) omega_mem, fun x hx ↦ ?_⟩
  have hxM := trans hw hx
  have read : x ∈ val G τ ↔ ∃ p ∈ G, Says p t x := by
    refine (hr _ hx G hg).trans ⟨?_, ?_⟩
    · exact fun ⟨p, hp, hpg⟩ ↦ ⟨p, hpg, p, hp, fun _ e ↦ e⟩
    rintro ⟨p, hpg, q, hq, s⟩
    have hq' := ((mem_antichainsIn _).mp (apply_mem_codomain htf hx)).2.1 hq
    exact ⟨q, hq, hg.upward hpg hq' (le.mpr ⟨hg.subset hpg, hq', s⟩)⟩
  constructor
  · intro e
    obtain ⟨p, hp, w⟩ := read.mp e
    obtain ⟨q, hq, ⟨k, hk, he⟩, -⟩ := hg.meets_definable_denseBelow hp
      (Q := fun q ↦ ∃ k ∈ Ω, cut t x k ∈ q) (by unfold cut mark; zfdef)
      fun r hr hrp ↦ by
        obtain ⟨l, h₁, h⟩ := add_cut hr htag (vh hx) (w.mono (le.mp hrp).2.2)
        exact ⟨_, h, le.mpr ⟨h, hr, ins _ _⟩, l, h₁, ZFSet.mem_insert _ _⟩
    refine ⟨k, hk, fun n hn hkn hd e ↦ ?_⟩
    obtain ⟨_, r, hr, hb⟩ := ZFSet.mem_sep.mp hd
    obtain ⟨u, hu, uq, ur⟩ := hg.directed hq ((mem_genericSet hg.subset).mp hr)
    obtain ⟨s, hs, hs'⟩ := (hl _ hx _ hn).mp e
    obtain ⟨v, hv, vu, vs⟩ := hg.directed hu hs
    have h : Legal N.carrier v := hg.subset hv
    exact h.raw.1 _ (vh hx) _ hn ((le.mp vs).2.2 hs') (h.raw.2.2 _ htag _ (vh hx) _ hn
      ((le.mp vu).2.2 ((le.mp ur).2.2 hb)) _ hkn ((le.mp vu).2.2 ((le.mp uq).2.2 he)))
  rintro ⟨k, hk, he⟩
  by_contra bad
  have hkM := trans (omega_mem (M := N.carrier)) hk
  obtain ⟨q, hq, -, hd⟩ := hg.exists_decides hg.one_mem
    (Q := fun q ↦ Says q t x ∨ ∃ n ∈ Ω, k ∈ n ∧ yes x n ∈ q ∧ ban t n ∈ q)
    (by unfold Says yes ban mark; zfdef)
  rcases hd with (hs | ⟨n, hn, hkn, hy, hb⟩) | hd
  · exact bad (read.mpr ⟨_, hq, hs⟩)
  · exact he n hn hkn (ZFSet.mem_sep.mpr ⟨hn, q, (mem_genericSet hg.subset).mpr hq, hb⟩)
      ((hl _ hx _ hn).mpr ⟨q, hq, hy⟩)
  have h : Legal N.carrier q := hg.subset hq
  obtain ⟨r, hr, s, w⟩ := add_ban h htag (vh hx) hk fun j hj e ↦
    bad (read.mpr ⟨_, hq, h.raw.2.1 _ htag _ (vh hx) _ hj e⟩)
  exact hd _ hr (le.mpr ⟨hr, h, s⟩) (.inr w)

/-! ### Reading the order of two branches -/

private def codes (M : Set Z) [TransitiveModel M] := ×ₛ Ω (×ₛ (fin M) (fin M))

private theorem codes_mem : codes M ∈ M :=
  prod_mem omega_mem (prod_mem (finSubsetsIn_mem omega_mem) (finSubsetsIn_mem omega_mem))

private theorem codes_countable : IsCountableIn M (codes M) :=
  isCountableIn_prod omega_mem (prod_mem (finSubsetsIn_mem omega_mem) (finSubsetsIn_mem omega_mem))
    isCountableIn_omega (isCountableIn_prod (finSubsetsIn_mem omega_mem)
      (finSubsetsIn_mem omega_mem) isCountableIn_finSubsetsIn_omega
        isCountableIn_finSubsetsIn_omega)

private def Hit (M : Set Z) [TransitiveModel M] (D p x y k : Z) :=
  ∃ n ∈ Ω, k ∈ n ∧ ∃ a ∈ fin M, ∃ b ∈ fin M,
    (∃ w ∈ apply D (P₂ n (P₂ a b)), w ⊆ p) ∧ Fits p x n a ∧ Fits p y n b

private theorem Hit.mono (h : Hit M D p x y k) (s : p ⊆ q) : Hit M D q x y k := by
  obtain ⟨n, hn, hkn, a, ha, b, hb, ⟨w, hw, g⟩, f, f'⟩ := h
  exact ⟨n, hn, hkn, a, ha, b, hb, ⟨w, hw, fun _ e ↦ s (g e)⟩, f.mono s, f'.mono s⟩

private theorem fit_generic (hg : IsGeneric (poset M) G) (hl : Branches M L G)
    (hx : x ∈ aleph1In M) (hn : n ∈ Ω) (ha : ∀ i ∈ n, i ∈ a ↔ P₂ x i ∈ L) :
    ∃ p ∈ G, Fits p x n a := by
  have each (i) (hi : i ∈ n) : ∃ p ∈ G,
      (i ∈ a → yes x i ∈ p) ∧ (i ∉ a → no x i ∈ p) := by
    have ho := isOrdinal_omega.isTransitive _ hn hi
    have hxm := trans (aleph1In_mem (M := M)) hx
    have him := trans (omega_mem (M := M)) ho
    have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
    obtain ⟨p, hp, d, -⟩ := hg.meets_definable_denseBelow hg.one_mem
      (Q := fun p ↦ yes x i ∈ p ∨ no x i ∈ p)
      (by unfold yes no mark; zfdef) fun q hq _ ↦ by
        by_cases e : yes x i ∈ q
        · exact ⟨q, hq, (poset M).le_refl q hq, .inl e⟩
        have h := add_no hq (vh hx) ho e
        exact ⟨_, h, le.mpr ⟨h, hq, ins _ _⟩, .inr (ZFSet.mem_insert _ _)⟩
    rcases d with d | d
    · have h := (ha _ hi).mpr ((hl _ hx _ ho).mpr ⟨_, hp, d⟩)
      exact ⟨_, hp, fun _ ↦ d, fun e ↦ (e h).elim⟩
    refine ⟨_, hp, fun e ↦ ?_, fun _ ↦ d⟩
    obtain ⟨q, hq, he⟩ := (hl _ hx _ ho).mp ((ha _ hi).mp e)
    obtain ⟨r, hr, rp, rq⟩ := hg.directed hp hq
    have h : Legal M r := hg.subset hr
    exact (h.raw.1 _ (vh hx) _ ho ((le.mp rq).2.2 he) ((le.mp rp).2.2 d)).elim
  obtain ⟨q, hq, -, h⟩ := filter_finite_lower_bound _ hg.toIsFilter omega_mem
    (mem_finSubsetsIn_of_finite omega_mem (finite_of_mem_omega hn)
      (isOrdinal_omega.subset_of_mem hn)) hg.one_mem each
  refine ⟨q, hq, fun i hi ↦ ?_⟩
  obtain ⟨p, _, ⟨e, e'⟩, s⟩ := h i hi
  exact ⟨fun a ↦ (le.mp s).2.2 (e a), fun a ↦ (le.mp s).2.2 (e' a)⟩

private theorem read_generic (hg : IsGeneric (poset N.carrier) G)
    (hl : Branches N.carrier L G) (hw : W ∈ (N.extend _ hg).carrier) :
    ∃ D ∈ N.carrier, ZFSet.IsFunc (codes N.carrier)
      (antichainsIn N.carrier (poset N.carrier)) D ∧
    ∀ x ∈ aleph1In N.carrier, ∀ y ∈ aleph1In N.carrier, ∀ k,
      Wins (N.extend _ hg).carrier L W x y k ↔ ∃ p ∈ G, Hit N.carrier D p x y k := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hw
  obtain ⟨D, hd, -, hr⟩ := ccc_nice_antichain_map N (poset N.carrier) codes_mem hτ hn
  obtain ⟨hm, hf⟩ := (mem_funsIn codes_mem (antichainsIn_mem _)).mp hd
  have eq := finSubsetsIn_eq_of_subset (N := (N.extend _ hg).carrier)
    (subset_genericExtension _ hg.one_mem) omega_mem
  refine ⟨D, hm, hf, fun x hx y hy k ↦ ?_⟩
  unfold Wins fin
  rw [eq]
  constructor
  · rintro ⟨n, hn, hkn, a, ha, b, hb, e, f, g⟩
    have hcode : P₂ n (P₂ a b) ∈ codes N.carrier :=
      ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩
    obtain ⟨w, hw, wg⟩ := (hr _ hcode G hg).mp e
    obtain ⟨p, hp, hpa⟩ := fit_generic hg hl hx hn f
    obtain ⟨q, hq, hqb⟩ := fit_generic hg hl hy hn g
    obtain ⟨r, hr, rp, rq⟩ := hg.directed hp hq
    obtain ⟨v, hv, vr, vw⟩ := hg.directed hr wg
    exact ⟨_, hv, n, hn, hkn, a, ha, b, hb, ⟨w, hw, (le.mp vw).2.2⟩,
      (hpa.mono (le.mp rp).2.2).mono (le.mp vr).2.2,
      (hqb.mono (le.mp rq).2.2).mono (le.mp vr).2.2⟩
  rintro ⟨p, hp, n, hn, hkn, a, ha, b, hb, ⟨w, hw, wp⟩, f, g⟩
  have hcode : P₂ n (P₂ a b) ∈ codes N.carrier :=
    ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩
  have ew := ((mem_antichainsIn _).mp (apply_mem_codomain hf hcode)).2.1 hw
  have back {z d} (hz : z ∈ aleph1In N.carrier) (fit : Fits p z n d) :
      ∀ i ∈ n, i ∈ d ↔ P₂ z i ∈ L := by
    intro i hi
    have ho := isOrdinal_omega.isTransitive _ hn hi
    refine ⟨fun e ↦ (hl _ hz _ ho).mpr ⟨p, hp, (fit _ hi).1 e⟩, fun e ↦ ?_⟩
    by_contra bad
    obtain ⟨q, hq, he⟩ := (hl _ hz _ ho).mp e
    obtain ⟨r, hr, rp, rq⟩ := hg.directed hp hq
    have h : Legal N.carrier r := hg.subset hr
    exact h.raw.1 _ (vh hz) _ ho ((le.mp rq).2.2 he) ((le.mp rp).2.2 ((fit _ hi).2 bad))
  exact ⟨n, hn, hkn, a, ha, b, hb, (hr _ hcode G hg).mpr
    ⟨w, hw, hg.upward hp ew (le.mpr ⟨hg.subset hp, ew, wp⟩)⟩, back hx f, back hy g⟩

/- First decide whether some increasing pair can fail all tests beyond a cutoff.
Below the resulting condition, hits above every cutoff are dense for every
increasing pair. Reflection transfers this density to the decreasing pair
(y+1,y), where y is the height of a countable elementary submodel containing
the name for the tests. -/
private theorem reflected_hit (hg : IsGeneric (poset M) G) (hd : D ∈ M)
    (hf : ZFSet.IsFunc (codes M) (antichainsIn M (poset M)) D)
    (upward : ∀ x ∈ aleph1In M, ∀ y ∈ aleph1In M, x ∈ y →
      ∀ k ∈ Ω, ∃ p ∈ G, Hit M D p x y k) :
    ∃ x ∈ aleph1In M, ∃ y ∈ aleph1In M, y ∈ x ∧
      ∀ k ∈ Ω, ∃ p ∈ G, Hit M D p x y k := by
  have hw := aleph1In_mem (M := M)
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  have hfin := finSubsetsIn_mem (omega_mem (M := M))
  have hp := conditions_mem (M := M)
  let Bad (p : Z) := ∃ x ∈ aleph1In M, ∃ y ∈ aleph1In M, x ∈ y ∧ ∃ k ∈ Ω,
    ∀ q ∈ conditions M, p ⊆ q → ¬ Hit M D q x y k
  have hbad : Definable1 M Bad := by
    unfold Bad Hit Fits fin yes no mark
    zfdef
  obtain ⟨base, hbase, -, dec⟩ := hg.exists_decides hg.one_mem hbad
  rcases dec with ⟨x, hx, y, hy, xy, k, hk, he⟩ | dec
  · obtain ⟨p, pg, hp⟩ := upward _ hx _ hy xy _ hk
    obtain ⟨q, qg, qb, qp⟩ := hg.directed hbase pg
    exact (he _ (hg.subset qg) (le.mp qb).2.2 (hp.mono (le.mp qp).2.2)).elim
  let I := antichainsIn M (poset M)
  have hi := antichainsIn_mem (poset M)
  obtain ⟨z, hz, hK⟩ := exists_parameter (V := M) (xs := [table M, vals M, codes M, D, I])
    (by simp [tm, vm, codes_mem, hd, I, hi])
  obtain ⟨θ, K, m, sub⟩ := exists_model (singleton_mem hz) (isCountableIn_singleton hz)
  have incl := hK θ K m (sub (ZFSet.mem_singleton.mpr rfl))
  have htK := incl (table M) (by simp)
  have hvK := incl (vals M) (by simp)
  have hcK := incl (codes M) (by simp)
  have hdK := incl D (by simp)
  have hiK := incl I (by simp)
  have small {i w} (hi : i ∈ codes M) (he : w ∈ apply D i) : Legal M w ∧ w ∈ K := by
    have ik := m.countable_subset hcK codes_countable hi
    obtain ⟨a, ak, e⟩ := m.pick (m.section_mem hiK hdK ik)
      ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hf hi, pair_apply_mem_of_isFunc hf hi⟩⟩
    have eq := apply_eq_of_mem (isFunction_of_isFunc hf) (ZFSet.mem_sep.mp e).2
    have hdk : apply D i ∈ K := eq.symm ▸ ak
    obtain ⟨ha, ant⟩ := (mem_antichainsIn _).mp (apply_mem_codomain hf hi)
    exact ⟨ant.1 he, m.countable_subset hdk (ccc _ ha ant) he⟩
  let y := Model.height M K
  let x := insert y y
  have hy : y ∈ aleph1In M := m.height_mem
  have hx : x ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 _ hy
  have yx : y ∈ x := ZFSet.mem_insert _ _
  have nx : x ∉ K := fun e ↦ ZFSet.mem_irrefl x
    ((isOrdinal_aleph1In.mem hx).isTransitive _ yx (show x ∈ y from ZFSet.mem_inter.mpr ⟨e, hx⟩))
  refine ⟨x, hx, y, hy, yx, fun k hk ↦ ?_⟩
  have hxM := trans hw hx
  have hyM := trans hw hy
  have hkM := trans (omega_mem (M := M)) hk
  obtain ⟨r, rg, hit, -⟩ := hg.meets_definable_denseBelow hbase
    (Q := fun p ↦ Hit M D p x y k)
    (by unfold Hit Fits fin yes no mark; zfdef) fun p leg pb ↦ by
      obtain ⟨q, _, hq, c, ck, hc, g⟩ := reflect m htK hvK leg hx
      have hl := merge leg hq g.agree
      have cy : c ∈ y := ZFSet.mem_inter.mpr ⟨ck, hc⟩
      have can : ∃ u ∈ conditions M, p ∪ q ⊆ u ∧ Hit M D u c y k := by
        by_contra! no
        exact dec _ hl (le.mpr ⟨hl, hg.subset hbase, fun _ e ↦ left_sub _ _ ((le.mp pb).2.2 e)⟩)
          ⟨c, hc, y, hy, cy, k, hk, no⟩
      obtain ⟨u, hu, s, n, hn, hkn, a, ha, b, hb, ⟨w, hw, wu⟩, fa, fb⟩ := can
      obtain ⟨hw', wk⟩ := small (ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩) hw
      obtain ⟨r, hr, pr, wr, ga, gb⟩ := mirror m (vh hx) (vh hy) hn nx
        (fun e ↦ ZFSet.mem_irrefl _ (e ▸ yx)) leg g (vh hc) hw' wk hu
        (fun _ e ↦ s (left_sub _ _ e)) (fun _ e ↦ s (right_sub _ _ e)) wu fa fb
      exact ⟨r, hr, le.mpr ⟨hr, leg, pr⟩, n, hn, hkn, a, ha, b, hb, ⟨w, hw, wr⟩, ga, gb⟩
  exact ⟨r, rg, hit⟩

private theorem claim (hg : IsGeneric (poset N.carrier) G) : Claim (N.extend _ hg).carrier := by
  obtain ⟨L, hl, hL⟩ := branches hg
  unfold Claim
  rw [ccc_aleph1In_eq N _ ccc hg]
  refine ⟨L, hl, fun _ h ↦ separated hg hL h, fun W hw h ↦ ?_⟩
  obtain ⟨D, hd, hf, hr⟩ := read_generic hg hL hw
  obtain ⟨x, hx, y, hy, xy, h⟩ := reflected_hit hg hd hf
    fun _ hx _ hy xy _ hk ↦ (hr _ hx _ hy _).mp (h _ hx _ hy xy _ hk)
  exact ⟨x, hx, y, hy, xy, fun _ hk ↦ (hr _ hx _ hy _).mpr (h _ hk)⟩

end Ground

/-- A family of subsets of the integers with separating tests, for which
no test on pairs of finite initial segments eventually recognizes the order. -/
public def Hypothesis := Ground.Claim Set.univ

/-- The finite-condition forcing gives the separating tests and reflects
arbitrarily late successes from the upper triangle to a decreasing pair. -/
public def consistent : ConsistentWithZFC Hypothesis := by
  apply Classical.choice
  obtain ⟨φ, hs, hφ⟩ := Ground.sentence
  obtain ⟨N, -⟩ := exists_ctm_ch_constructible.{0}
  obtain ⟨G, hg, -⟩ := exists_generic N (Ground.poset N.carrier) (Ground.nil (M := N.carrier))
  exact ⟨φ, hs, hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _), N.extend _ hg,
    (hφ _ (fun _ ↦ ∅) (fun _ ↦ empty_mem _)).mpr (Ground.claim hg)⟩

/-! ### Decoding in the ambient universe -/

open UniverseCode

private abbrev I₁ := (Ordinal.omega.{0} 1).ToType
local notation "P₂" => ZFSet.pair

private abbrev index := ord (aleph1In_univ.{0})

private def branch (L : Z) (x : I₁) (n : ℕ) : Bool :=
  by classical exact decide (P₂ (index.enc x) (zfNat n) ∈ L)

private theorem separation {L : Z}
    (h : ∀ F ∈ (Set.univ : Set Z), ∃ D ∈ (Set.univ : Set Z),
      Ground.Separated L F D (aleph1In Set.univ)) (S : Set I₁) :
    ∃ F : ℕ → Set C, (∀ n, IsClosed (F n)) ∧ ∀ i, (i ∈ S ↔ ∃ n, branch L i ∈ F n) := by
  classical
  obtain ⟨D, _, he⟩ := h (index.subsetCode S) (mem_univ _)
  let F (k : ℕ) := ⋂ (n : ℕ) (_ : k < n) (_ : zfNat n ∈ D), {x : C | x n = false}
  refine ⟨F, fun _ ↦ isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply n) continuous_const, fun i ↦ ?_⟩
  rw [← index.enc_mem, he _ (index.mem i), exists_mem_omega]
  refine exists_congr fun k ↦ ?_
  rw [forall_mem_omega]
  simp only [F, mem_iInter, mem_ofPred_eq, zfNat_mem_iff, branch, decide_eq_false_iff_not]

private def digit (a : Z) (i : ℕ) : Bool := by classical exact decide (zfNat i ∈ a)

private theorem equal_prefix {L a : Z} {x : I₁} {n : ℕ}
    (h : ∀ i ∈ zfNat n, i ∈ a ↔ P₂ (index.enc x) i ∈ L) :
    branchPrefix (digit a) n = branchPrefix (branch L x) n := by
  classical
  refine (branchPrefix_eq_iff _ _ _ _).mpr ⟨rfl, fun i hi ↦ ?_⟩
  rw [Bool.eq_iff_iff, digit, branch, decide_eq_true_eq, decide_eq_true_eq]
  exact h _ (zfNat_mem_iff.mpr hi)

private def winning (W : Set (List Bool × List Bool)) :=
  ZFSet.sep (fun z ↦ ∃ n : ℕ, ∃ a b : Z, z = P₂ (zfNat n) (P₂ a b) ∧
    (branchPrefix (digit a) n, branchPrefix (digit b) n) ∈ W) (Ground.codes Set.univ)

private theorem wins_iff (W : Set (List Bool × List Bool)) (L : Z) (x y : I₁) (k : ℕ) :
    Ground.Wins Set.univ L (winning W) (index.enc x) (index.enc y) (zfNat k) ↔
      ∃ n > k, (branchPrefix (branch L x) n, branchPrefix (branch L y) n) ∈ W := by
  constructor
  · rintro ⟨n, _, hkn, a, _, b, _, w, hx, hy⟩
    obtain ⟨_, l, u, v, e, g⟩ := ZFSet.mem_sep.mp w
    obtain ⟨rfl, ee⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ee
    rw [equal_prefix hx, equal_prefix hy] at g
    exact ⟨l, zfNat_mem_iff.mp hkn, g⟩
  rintro ⟨n, hkn, g⟩
  let f (x : I₁) := ZFSet.sep (fun i ↦ P₂ (index.enc x) i ∈ L) (zfNat n)
  have hn := zfNat_mem_omega.{0} n
  have hf (x : I₁) : f x ∈ Ground.fin Set.univ :=
    mem_finSubsetsIn_of_finite omega_mem
      ((finite_of_mem_omega hn).subset fun _ e ↦ (ZFSet.mem_sep.mp e).1)
      fun _ e ↦ isOrdinal_omega.isTransitive _ hn (ZFSet.mem_sep.mp e).1
  have he (x : I₁) : ∀ i ∈ zfNat n, i ∈ f x ↔ P₂ (index.enc x) i ∈ L :=
    fun _ hi ↦ ZFSet.mem_sep.trans (and_iff_right hi)
  refine ⟨_, hn, zfNat_mem_iff.mpr hkn, _, hf x, _, hf y, ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hf x, hf y⟩⟩, n, _, _, rfl, ?_⟩,
    he x, he y⟩
  rwa [equal_prefix (he x), equal_prefix (he y)]

/-- The square of the Cantor tree on the coded branches is not normal. -/
public theorem disproved (h : Hypothesis) : ¬ ReedNormalLocallyCompactMooreSquareNormal := by
  obtain ⟨L, _, sep, triangle⟩ := h
  have inj : Function.Injective (branch L) := by
    intro i j he
    obtain ⟨F, _, hf⟩ := separation sep {j}
    exact (hf i).mpr (he.symm ▸ (hf j).mp rfl)
  have hq : IsQSubset (range (branch L)) := by
    intro S hs
    obtain ⟨F, hf, he⟩ := separation sep (branch L ⁻¹' S)
    refine ⟨F, hf, Set.ext fun y ↦ ?_⟩
    constructor
    · intro hy
      obtain ⟨i, rfl⟩ := hs hy
      obtain ⟨n, hn⟩ := (he i).mp hy
      exact mem_iUnion.mpr ⟨n, hn, mem_range_self _⟩
    intro hy
    obtain ⟨n, hn, i, rfl⟩ := mem_iUnion.mp hy
    exact (he i).mpr ⟨n, hn⟩
  refine order_obstruction inj hq ?_
  rintro ⟨W, hw⟩
  specialize triangle (winning W) (mem_univ _) (by
    intro x hx y hy hxy k hk
    obtain ⟨i, rfl⟩ := (index.mem_iff x).mp hx
    obtain ⟨j, rfl⟩ := (index.mem_iff y).mp hy
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, hm⟩ := eventually_atTop.mp (hw i j)
    exact (wins_iff W L i j l).mpr ⟨max (l + 1) m, by omega,
      (hm _ (le_max_right _ _)).mpr (ord_mem_ord.mp hxy)⟩)
  obtain ⟨x, hx, y, hy, hyx, hs⟩ := triangle
  obtain ⟨i, rfl⟩ := (index.mem_iff x).mp hx
  obtain ⟨j, rfl⟩ := (index.mem_iff y).mp hy
  obtain ⟨m, hm⟩ := eventually_atTop.mp (hw i j)
  obtain ⟨n, hn, g⟩ := (wins_iff W L i j m).mp (hs _ (zfNat_mem_omega m))
  exact (ord_mem_ord.mp hyx).not_gt ((hm n hn.le).mp g)

end
end TopologyByExample.OpenProblems.Resolved.TbeOp1696
