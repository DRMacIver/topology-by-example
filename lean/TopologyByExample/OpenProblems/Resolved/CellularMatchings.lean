/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Data.Set.Card.Arithmetic
import all TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part03
import TopologyByExample.Axioms.CichonDiagram

/-!
# Matching cellular entourages and the uniformity of the meagre ideal

The two-cycles of a generic function hit infinitely many edges of any fixed nontrivial
cellular finitary entourage. Conversely, an eventual escape from the rows of a small
family of entourages yields a matching almost disjoint from each of them.

The equality `↑↓ = non(ℳ)` also follows from inequalities of T. Banakh, *Small uncountable
cardinals in large-scale topology*, Theorem 8.1, and from C. Brech, J. Brendle and M. Telles,
*Density cardinals*, Corollary 14. The lemmas on matchings and on indiscrete structures parallel
those of Deklan Webster in `CoarseAlternatingPaths` and `CellularCoarseCH`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.CellularMatchings

open QagtPartQ3

private abbrev Rel := Set (ℕ × ℕ)

private def matching (R : ℕ → ℕ → Prop) : Rel := {p | p.1 = p.2 ∨ R p.1 p.2}

private theorem good {R : ℕ → ℕ → Prop}
    (hs : ∀ {x y}, R x y → R y x) (hu : ∀ {x y z}, R x y → R x z → y = z)
    (hi : {x | ∃ y, y ≠ x ∧ R x y}.Infinite) :
    IsNontrivialCellFinEnt (matching R) := by
  have symm (x y : ℕ) (h : (x, y) ∈ matching R) : (y, x) ∈ matching R :=
    h.imp Eq.symm hs
  refine ⟨⟨2, fun x ↦ ?_⟩, ⟨fun _ ↦ Or.inl rfl, symm, ?_⟩, hi.mono ?_⟩
  · have h : {y | R x y}.Subsingleton := fun _ hy _ hz ↦ hu hy hz
    have hc : {y | (y, x) ∈ matching R} = {y | (x, y) ∈ matching R} := by
      ext y
      exact ⟨symm y x, symm x y⟩
    have hr : {y | (x, y) ∈ matching R} = insert x {y | R x y} := by
      ext y
      simp [matching, eq_comm]
    rw [hc, hr]
    have hb := (ncard_insert_le x {y | R x y}).trans
      (Nat.add_le_add_right ((ncard_le_one h.finite).mpr h) 1)
    exact ⟨h.finite.insert x, hb, h.finite.insert x, hb⟩
  · intro x y z
    change x = y ∨ R x y → y = z ∨ R y z → _
    rintro (rfl | h) h'
    · exact h'
    rcases h' with rfl | h'
    · exact Or.inr h
    exact Or.inl (hu (hs h) h')
  · rintro x ⟨y, hne, h⟩
    exact ⟨y, hne, Or.inr h⟩

private def cycle (f : ℕ → ℕ) (x y : ℕ) : Prop := f x = y ∧ f y = x

private def hits (E : Rel) (n : ℕ) : Set (ℕ → ℕ) :=
  {f | ∃ x y, n < x ∧ y ≠ x ∧ (x, y) ∈ E ∧ cycle f x y}

private theorem hits_open (E : Rel) (n : ℕ) : IsOpen (hits E n) := by
  rw [isOpen_iff_mem_nhds]
  rintro f ⟨x, y, hx, hne, he, hxy, hyx⟩
  have eq (i j : ℕ) (hij : f i = j) : {g : ℕ → ℕ | g i = j} ∈ 𝓝 f :=
    (continuous_apply i).continuousAt ((isOpen_discrete {j}).mem_nhds hij)
  exact mem_of_superset (inter_mem (eq x y hxy) (eq y x hyx))
    fun _ h ↦ ⟨x, y, hx, hne, he, h⟩

private theorem hits_dense {E : Rel} (he : IsNontrivialCellFinEnt E) (n : ℕ) :
    Dense (hits E n) := by
  intro f
  rw [mem_closure_iff_nhds]
  intro U hU
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨I, t, ht, hsub⟩ := hU
  let bad := Iic n ∪ (I : Set ℕ) ∪ ⋃ y ∈ (I : Set ℕ), {x | (x, y) ∈ E}
  have hb : bad.Finite := ((finite_Iic n).union I.finite_toSet).union
    (I.finite_toSet.biUnion fun y _ ↦ (he.1.choose_spec y).2.2.1)
  obtain ⟨x, ⟨y, hne, hxy⟩, hx⟩ := he.2.2.exists_notMem_finite hb
  have hnx : n < x := lt_of_not_ge fun h ↦ hx (Or.inl (Or.inl h))
  have hxi : x ∉ I := fun h ↦ hx (Or.inl (Or.inr h))
  have hyi : y ∉ I := fun h ↦ hx (Or.inr (mem_biUnion h hxy))
  let g (i : ℕ) := if i ∈ I then f i else if i = x then y else x
  refine ⟨g, hsub ?_, x, y, hnx, hne, hxy, ?_⟩
  · intro i hi
    simpa [g, show i ∈ I from hi] using mem_of_mem_nhds (ht i)
  · simp [cycle, g, hxi, hyi, hne]

private theorem meet_all {S : Set (ℕ → ℕ)} (hs : ¬ IsMeagre S) {E : Rel}
    (he : IsNontrivialCellFinEnt E) :
    ∃ f ∈ S, {x | ∃ y, y ≠ x ∧ (x, y) ∈ E ∧ cycle f x y}.Infinite := by
  have hres : (⋂ n, hits E n) ∈ residual (ℕ → ℕ) :=
    countable_iInter_mem.mpr fun n ↦ residual_of_dense_open (hits_open E n) (hits_dense he n)
  obtain ⟨f, hf, hall⟩ : (S ∩ ⋂ n, hits E n).Nonempty := by
    by_contra hn
    exact hs (mem_of_superset hres fun f h hfs ↦ hn ⟨f, hfs, h⟩)
  refine ⟨f, hf, fun hfin ↦ ?_⟩
  obtain ⟨n, hn⟩ := hfin.bddAbove
  obtain ⟨x, y, hnx, h⟩ := mem_iInter.mp hall n
  exact hnx.not_ge (hn (show x ∈ _ from ⟨y, h⟩))

private theorem upper {S : Set (ℕ → ℕ)} (hs : ¬ IsMeagre S) :
    upDownCellCard ≤ #S := by
  let A := {E ∈ (fun f ↦ matching (cycle f)) '' S | IsNontrivialCellFinEnt E}
  have hcard : #A ≤ #S := (mk_le_mk_of_subset (sep_subset _ _)).trans mk_image_le
  refine le_trans (csInf_le' ⟨A, rfl, fun _ ha ↦ ha.2, ?_⟩) hcard
  intro E he
  obtain ⟨f, hf, hi⟩ := meet_all hs he
  have hA : matching (cycle f) ∈ A := by
    refine ⟨⟨f, hf, rfl⟩, good (fun h ↦ h.symm) (fun h k ↦ h.1.symm.trans k.1) (hi.mono ?_)⟩
    rintro x ⟨y, hn, _, h⟩
    exact ⟨y, hn, h⟩
  refine ⟨matching (fun x y ↦ (x, y) ∈ E ∧ cycle f x y), good ?_ ?_ hi, _, hA, ?_⟩
  · exact fun h ↦ ⟨he.2.1.2.1 _ _ h.1, h.2.symm⟩
  · exact fun h k ↦ h.2.1.symm.trans k.2.1
  · rintro ⟨x, y⟩ h
    change x = y ∨ (x, y) ∈ E ∧ cycle f x y at h
    rcases h with rfl | h
    · exact ⟨he.2.1.1 _, Or.inl rfl⟩
    exact ⟨h.1, Or.inr h.2⟩

private theorem avoid {A : Set Rel} (ha : ∀ E ∈ A, IsNontrivialCellFinEnt E)
    {g : ℕ → ℕ} (hg : ∀ᶠ n in atTop, n < g n)
    (havoid : ∀ E ∈ A, ∀ᶠ n in atTop, (n, g n) ∉ E) :
    ∃ M, IsNontrivialCellFinEnt M ∧ ∀ E ∈ A, ∀ D, IsNontrivialCellFinEnt D → ¬ D ⊆ M ∩ E := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp hg
  obtain ⟨a, hm, hag⟩ : ∃ a : ℕ → ℕ, StrictMono a ∧ ∀ i, a (i+1) = g (a i) := by
    let a (i : ℕ) : ℕ := Nat.rec n (fun _ x ↦ g x) i
    have ha_ge (i : ℕ) : n ≤ a i := by
      induction i with
      | zero => exact le_rfl
      | succ i ih => exact ih.trans (hn _ ih).le
    exact ⟨a, strictMono_nat_of_lt_succ fun i ↦ hn _ (ha_ge i), fun i ↦ rfl⟩
  let R (x y : ℕ) := ∃ i, (x = a (2*i) ∧ y = a (2*i+1)) ∨
    (x = a (2*i+1) ∧ y = a (2*i))
  refine ⟨matching R, good ?_ ?_ ?_, ?_⟩
  · rintro x y ⟨i, h⟩
    exact ⟨i, h.symm.imp And.symm And.symm⟩
  · rintro x y z ⟨i, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩ ⟨j, ⟨e, rfl⟩ | ⟨e, rfl⟩⟩
    all_goals
      have := hm.injective e
      first | omega | exact congrArg a (by omega)
  · intro hfin
    obtain ⟨i, hi⟩ := hfin.bddAbove
    have hlt : i < a (2*(i+1)) :=
      lt_of_lt_of_le (show i < 2*(i+1) by omega) (hm.id_le _)
    exact hlt.not_ge (hi ⟨_, (hm (Nat.lt_succ_self (2*(i+1)))).ne', i+1, Or.inl ⟨rfl, rfl⟩⟩)
  · intro E he D hd hsub
    obtain ⟨k, hk⟩ := eventually_atTop.mp (havoid E he)
    apply hd.2.2
    refine (finite_Iic (a (2*k+1))).subset ?_
    rintro x ⟨y, hne, hxy⟩
    obtain ⟨h, hexy⟩ := hsub hxy
    change x = y ∨ R x y at h
    have bound (i : ℕ) (hi : (a (2*i), a (2*i+1)) ∈ E) : i < k := by
      by_contra! hik
      rw [hag] at hi
      exact hk _ (hik.trans ((show i ≤ 2*i by omega).trans (hm.id_le _))) hi
    rcases h with h | ⟨i, ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩⟩
    · exact (hne h.symm).elim
    · have := bound i hexy
      exact hm.monotone (show 2*i ≤ 2*k+1 by omega)
    · have := bound i ((ha E he).2.1.2.1 _ _ hexy)
      exact hm.monotone (show 2*i+1 ≤ 2*k+1 by omega)

private theorem section_bound {s : Set ℕ} {t : ℕ → Set ℕ} {m n : ℕ}
    (hs : s.Finite) (hs' : s.ncard ≤ m) (ht : ∀ i, (t i).Finite) (ht' : ∀ i, (t i).ncard ≤ n) :
    (⋃ i ∈ s, t i).Finite ∧ (⋃ i ∈ s, t i).ncard ≤ m * n := by
  refine ⟨hs.biUnion fun i _ ↦ ht i, (hs.ncard_biUnion_le t).trans ?_⟩
  rw [finsum_mem_eq_finite_toFinset_sum _ hs]
  refine (Finset.sum_le_sum (fun i (_ : i ∈ hs.toFinset) ↦ ht' i)).trans ?_
  simpa [← ncard_eq_toFinset_card _ hs] using Nat.mul_le_mul_right n hs'

private theorem full : IsFinitaryCoarseNat {E | IsFinitaryEntourage E} := by
  refine ⟨⟨⟨1, by simp [eq_comm]⟩, ?_, ?_, ?_, ?_, ?_⟩, fun _ h ↦ h⟩
  · rintro E ⟨m, he⟩ F hf
    refine ⟨m, fun x ↦ ?_⟩
    have h₁ : {y | (x, y) ∈ F} ⊆ {y | (x, y) ∈ E} := fun _ h ↦ hf h
    have h₂ : {y | (y, x) ∈ F} ⊆ {y | (y, x) ∈ E} := fun _ h ↦ hf h
    obtain ⟨ha, hb, hc, hd⟩ := he x
    exact ⟨ha.subset h₁, (ncard_le_ncard h₁ ha).trans hb,
      hc.subset h₂, (ncard_le_ncard h₂ hc).trans hd⟩
  · rintro E ⟨m, he⟩ F ⟨n, hf⟩
    refine ⟨m+n, fun x ↦ ?_⟩
    obtain ⟨ha, hb, hc, hd⟩ := he x
    obtain ⟨ha', hb', hc', hd'⟩ := hf x
    exact ⟨ha.union ha', (ncard_union_le _ _).trans (add_le_add hb hb'), hc.union hc',
      (ncard_union_le _ _).trans (add_le_add hd hd')⟩
  · rintro E ⟨m, he⟩
    exact ⟨m, fun x ↦ ⟨(he x).2.2.1, (he x).2.2.2, (he x).1, (he x).2.1⟩⟩
  · rintro E ⟨m, he⟩ F ⟨n, hf⟩
    refine ⟨m*n, fun x ↦ ?_⟩
    have hr := section_bound (he x).1 (he x).2.1 (fun z ↦ (hf z).1) (fun z ↦ (hf z).2.1)
    have hc := section_bound (hf x).2.2.1 (hf x).2.2.2 (fun z ↦ (he z).2.2.1)
      (fun z ↦ (he z).2.2.2)
    rw [mul_comm n m] at hc
    have e₁ : (⋃ z ∈ {z | (x, z) ∈ E}, {y | (z, y) ∈ F}) =
        {y | ∃ z, (x, z) ∈ E ∧ (z, y) ∈ F} := by ext; simp
    have e₂ : (⋃ z ∈ {z | (z, x) ∈ F}, {y | (y, z) ∈ E}) =
        {y | ∃ z, (y, z) ∈ E ∧ (z, x) ∈ F} := by ext; simp [and_comm]
    rw [e₁] at hr
    rw [e₂] at hc
    exact ⟨hr.1, hr.2, hc⟩
  · intro x y
    refine ⟨1, fun z ↦ ?_⟩
    have hr : {w | (z, w) ∈ ({(x, y)} : Rel)}.Subsingleton :=
      fun _ h _ k ↦ congrArg Prod.snd (Eq.trans h (Eq.symm k))
    have hc : {w | (w, z) ∈ ({(x, y)} : Rel)}.Subsingleton :=
      fun _ h _ k ↦ congrArg Prod.fst (Eq.trans h (Eq.symm k))
    exact ⟨hr.finite, (ncard_le_one hr.finite).mpr hr, hc.finite,
      (ncard_le_one hc.finite).mpr hc⟩

private theorem full_inseparated : IsInseparatedCoarseNat {E | IsFinitaryEntourage E} := by
  intro A B ha hb
  let a (i : ℕ) := (ha.natEmbedding _ i).val
  let b (i : ℕ) := (hb.natEmbedding _ i).val
  have ha' : Function.Injective a := Subtype.val_injective.comp (ha.natEmbedding _).injective
  have hb' : Function.Injective b := Subtype.val_injective.comp (hb.natEmbedding _).injective
  let E : Rel := {p | ∃ i, p.1 = a i ∧ p.2 = b i}
  refine ⟨E, ⟨1, fun x ↦ ?_⟩, fun h ↦ infinite_range_of_injective ha' (h.1.subset ?_)⟩
  · have hr : {y | (x, y) ∈ E}.Subsingleton := by
      rintro y ⟨i, hi, hy⟩ z ⟨j, hj, hz⟩
      exact hy.trans ((congrArg b (ha' (hi.symm.trans hj))).trans hz.symm)
    have hc : {y | (y, x) ∈ E}.Subsingleton := by
      rintro y ⟨i, hy, hi⟩ z ⟨j, hz, hj⟩
      exact hy.trans ((congrArg a (hb' (hi.symm.trans hj))).trans hz.symm)
    exact ⟨hr.finite, (ncard_le_one hr.finite).mpr hr, hc.finite,
      (ncard_le_one hc.finite).mpr hc⟩
  · rintro _ ⟨i, rfl⟩
    exact ⟨(ha.natEmbedding _ i).property, b i, (hb.natEmbedding _ i).property, i, rfl, rfl⟩

private theorem indiscrete {A : Set Rel} (ha : IsFinitaryCoarseNat A)
    (hi : IsInseparatedCoarseNat A) : IsIndiscreteCoarseNat A := by
  intro S hs
  let f (i : ℕ) := (hs.natEmbedding _ i).val
  have hf : Function.Injective f := Subtype.val_injective.comp (hs.natEmbedding _).injective
  have he : Function.Injective (fun i : ℕ ↦ f (2*i)) := by
    intro i j h
    have : 2*i = 2*j := hf h
    omega
  have ho : Function.Injective (fun i : ℕ ↦ f (2*i+1)) := by
    intro i j h
    have : 2*i+1 = 2*j+1 := hf h
    omega
  have hd (i j : ℕ) : f (2*i) ≠ f (2*j+1) := hf.ne (by omega)
  obtain ⟨E, hE, hn⟩ := hi _ _ (infinite_range_of_injective he) (infinite_range_of_injective ho)
  refine ⟨_, ha.1.2.2.1 E hE _ (ha.1.2.2.2.1 E hE), fun h ↦ hn ⟨h.subset ?_, h.subset ?_⟩⟩
  · rintro _ ⟨⟨i, rfl⟩, _, ⟨j, rfl⟩, hij⟩
    exact ⟨(hs.natEmbedding _ _).property, _, (hs.natEmbedding _ _).property,
      (hd i j).symm, Or.inl hij⟩
  · rintro _ ⟨⟨j, rfl⟩, _, ⟨i, rfl⟩, hij⟩
    exact ⟨(hs.natEmbedding _ _).property, _, (hs.natEmbedding _ _).property, hd i j, Or.inr hij⟩

private theorem lower_of_avoidance {κ : Cardinal.{0}}
    (hsucc : ∀ {μ}, μ < κ → μ + 1 < κ)
    (havoidance : ∀ {Φ : Set (ℕ → Finset ℕ)}, (∀ φ ∈ Φ, ∀ n, (φ n).card ≤ n + 1) →
      #Φ < κ → ∃ g : ℕ → ℕ, ∀ φ ∈ Φ, ∀ᶠ n in atTop, g n ∉ φ n) :
    κ ≤ upDownCellCard := by
  let all := {E : Rel | IsNontrivialCellFinEnt E}
  refine le_csInf ⟨#all, all, rfl, fun _ h ↦ h, fun E he ↦ ⟨E, he, E, he, subset_inter
    Subset.rfl Subset.rfl⟩⟩ ?_
  rintro _ ⟨A, rfl, ha, hw⟩
  by_contra! hlt
  have hf (B : A) : IsFinitaryEntourage B.val := (ha _ B.property).1
  choose b hb using hf
  let row (B : A) (n : ℕ) := if b B ≤ n then (hb B n).1.toFinset else ∅
  let init (n : ℕ) := Finset.range (n + 1)
  let Φ := insert init (range row)
  have hΦ : #Φ < κ := by
    have hm : #Φ ≤ #A + 1 :=
      mk_insert_le.trans (add_le_add mk_range_le le_rfl)
    exact hm.trans_lt (hsucc hlt)
  have hsize : ∀ φ ∈ Φ, ∀ n, (φ n).card ≤ n + 1 := by
    rintro φ (rfl | ⟨B, rfl⟩) n
    · simp [init]
    unfold row
    split_ifs with h
    · rw [← ncard_eq_toFinset_card _ (hb B n).1]
      exact (hb B n).2.1.trans (h.trans (Nat.le_succ _))
    simp
  obtain ⟨g, hg⟩ := havoidance hsize hΦ
  have hg' : ∀ᶠ n in atTop, n < g n := by
    filter_upwards [hg init (mem_insert _ _)] with n hn
    exact Nat.le_of_not_lt (fun h ↦ hn (Finset.mem_range.mpr h))
  have havoid : ∀ E ∈ A, ∀ᶠ n in atTop, (n, g n) ∉ E := by
    intro E he
    let B : A := ⟨E, he⟩
    filter_upwards [hg (row B) (mem_insert_of_mem _ (mem_range_self B)),
      eventually_ge_atTop (b B)] with n hn hge
    intro h
    apply hn
    unfold row
    rw [ite_eq_left hge]
    exact (hb B n).1.mem_toFinset.mpr h
  obtain ⟨M, hm, hno⟩ := avoid ha hg' havoid
  obtain ⟨D, hd, E, he, hsub⟩ := hw M hm
  exact hno E he D hd hsub

private theorem upper_baire :
    upDownCellCard ≤ sInf {κ | ∃ S : Set (ℕ → ℕ), ¬ IsMeagre S ∧ #S = κ} := by
  refine le_csInf ⟨_, univ, not_isMeagre_of_isOpen isOpen_univ univ_nonempty, rfl⟩ ?_
  rintro _ ⟨S, hs, rfl⟩
  exact upper hs

private theorem sigma_of_indiscrete {κ : Cardinal.{0}}
    (h : ∀ {A : Set Rel}, IsFinitaryCoarseNat A → IsIndiscreteCoarseNat A →
      κ ≤ coarseWeightNat A) : κ ≤ sigmaCoarseCard := by
  refine le_csInf ⟨_, _, full, full_inseparated, rfl⟩ ?_
  rintro _ ⟨A, ha, hi, rfl⟩
  exact h ha (indiscrete ha hi)

open Solutions.TbeOp1685 CardinalCharacteristics

private theorem lower : nonMeagre ≤ upDownCellCard :=
  lower_of_avoidance add_one_lt_nonMeagre
    (exists_avoid_slaloms (h := fun n ↦ n + 1) (by simp))

private theorem bound : upDownCellCard ≤ nonMeagre := by
  have heq : nonMeagre = meagreUniformityNumber := meagreUniformityNumberOf_real
  rw [heq]
  exact upper_baire

/-- The cellular matching cardinal is the uniformity of the meagre ideal. -/
public theorem upDown_eq_nonMeagre : upDownCellCard = nonMeagre :=
  le_antisymm bound lower

/-- TBE-OP-3402 fails in ZFC because every inseparated finitary coarse structure
has weight at least the cellular matching cardinal. -/
public theorem disproved3402 : ¬ BanakhProtasovSigmaLtUpDownCell :=
  not_lt_of_ge (bound.trans (sigma_of_indiscrete nonMeagre_le_coarseWeightNat))

/-- TBE-OP-3403 fails in ZFC by slalom avoidance. -/
public theorem disproved3403 : ¬ BanakhProtasovUpDownCellLtNonMeagre :=
  not_lt_of_ge lower

end TopologyByExample.OpenProblems.Resolved.CellularMatchings
