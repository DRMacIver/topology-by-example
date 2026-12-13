/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedFiniteRemoval
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Countable closed separators in Polish biconnected spaces

See the source notes in `notes/connectedness-separation-study/conjecture-5-formalization.md`.

This file was written by Gemini (Google's AI model) and reorganised by Codex (OpenAI's AI model)
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal Ordinal Filter

namespace TopologyByExample

section PolishCountableSeparators

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A closed separator of `X` is a closed set whose complement is the union of two
disjoint nonempty open sets. -/
def ClosedSeparator (S : Set X) : Prop :=
  IsClosed S ∧ ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
    U.Nonempty ∧ V.Nonempty ∧ U ∪ V = Sᶜ

/-- In a completely normal space, any subset meeting every closed separator is
preconnected. -/
theorem isPreconnected_of_forall_closedSeparator_inter_nonempty [CompletelyNormalSpace X]
    {A : Set X} (hA : ∀ S : Set X, ClosedSeparator S → (A ∩ S).Nonempty) :
    IsPreconnected A := by
  by_contra hn
  obtain ⟨a, b, han, hbn, hab, hsep⟩ := exists_separatedPair hn
  have hdisj_nhds : Disjoint (𝓝ˢ a) (𝓝ˢ b) :=
    completely_normal hsep.2.symm hsep.1
  obtain ⟨U, hUa, V, hVb, hUV⟩ := Filter.disjoint_iff.mp hdisj_nhds
  obtain ⟨U₀, hU₀_open, haU₀, hU₀U⟩ := mem_nhdsSet_iff_exists.mp hUa
  obtain ⟨V₀, hV₀_open, hbV₀, hV₀V⟩ := mem_nhdsSet_iff_exists.mp hVb
  have hdisj₀ : Disjoint U₀ V₀ := hUV.mono hU₀U hV₀V
  let S : Set X := (U₀ ∪ V₀)ᶜ
  have hS : ClosedSeparator S := by
    refine ⟨(hU₀_open.union hV₀_open).isClosed_compl, U₀, V₀, hU₀_open, hV₀_open, hdisj₀,
      han.mono haU₀, hbn.mono hbV₀, (compl_compl (U₀ ∪ V₀)).symm⟩
  obtain ⟨x, hxA, hxS⟩ := hA S hS
  have hxab : x ∈ a ∪ b := hab.symm ▸ hxA
  exact hxS (hxab.elim (fun h ↦ Or.inl (haU₀ h)) (fun h ↦ Or.inr (hbV₀ h)))

/-- In a second-countable space, there are at most continuum many closed sets. -/
private theorem mk_closed_le_continuum [SecondCountableTopology X] :
    #{S : Set X // IsClosed S} ≤ continuum.{u} := by
  obtain ⟨b, hbc, _, hb⟩ := TopologicalSpace.exists_countable_basis X
  let : Countable b := hbc.to_subtype
  let f : {S : Set X // IsClosed S} → Set b := fun S ↦ {U | (U : Set X) ⊆ S.valᶜ}
  have hf : Function.Injective f := by
    intro S T hST
    apply Subtype.ext
    rw [← compl_inj_iff]
    have hSopen : IsOpen S.valᶜ := S.property.isOpen_compl
    have hTopen : IsOpen T.valᶜ := T.property.isOpen_compl
    ext x
    constructor
    · intro hx
      obtain ⟨U, hUb, hxU, hUS⟩ := hb.exists_subset_of_mem_open hx hSopen
      have hUT : (⟨U, hUb⟩ : b) ∈ f T := hST ▸ hUS
      exact hUT hxU
    · intro hx
      obtain ⟨U, hUb, hxU, hUT⟩ := hb.exists_subset_of_mem_open hx hTopen
      have hUS : (⟨U, hUb⟩ : b) ∈ f S := hST.symm ▸ hUT
      exact hUS hxU
  calc
    #{S : Set X // IsClosed S} ≤ #(Set b) := Cardinal.mk_le_of_injective hf
    _ = 2 ^ #b := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = continuum.{u} := Cardinal.two_power_aleph0

/-- Every uncountable closed subset of a Polish space has cardinality at least continuum. -/
private theorem continuum_le_mk_of_isClosed_not_countable [PolishSpace X] {S : Set X}
    (hS : IsClosed S) (hunc : ¬S.Countable) : continuum.{u} ≤ #S := by
  obtain ⟨f, hfS, -, hfinj⟩ := hS.exists_nat_bool_injection_of_not_countable hunc
  let g : ULift.{u} (ℕ → Bool) → S := fun x ↦ ⟨f x.down, hfS (mem_range_self _)⟩
  have hginj : Function.Injective g := fun x y h ↦
    ULift.ext (hfinj (congrArg Subtype.val h))
  have hcard : #(ULift.{u} (ℕ → Bool)) = continuum.{u} := by
    rw [Cardinal.mk_uLift]
    have hnb : #(ℕ → Bool) = continuum.{0} := by
      simp [Cardinal.mk_pi, Cardinal.two_power_aleph0]
    rw [hnb, Cardinal.lift_continuum]
  rw [← hcard]
  exact Cardinal.mk_le_of_injective hginj

omit [TopologicalSpace X] in
/-- Given disjoint countable seed sets `A₀, B₀` and a family of at most continuum many
sets each of size at least continuum, we can extend `A₀, B₀` to disjoint sets `A, B`
both meeting every set in the family. -/
private theorem exists_disjoint_transversals_of_continuum_family
    {A₀ B₀ : Set X} (hdisj₀ : Disjoint A₀ B₀) (hA₀ : A₀.Countable) (hB₀ : B₀.Countable)
    {𝒢 : Set (Set X)} (h𝒢card : #𝒢 ≤ continuum.{u})
    (h𝒢size : ∀ S ∈ 𝒢, continuum.{u} ≤ #S) :
    ∃ A B : Set X, A₀ ⊆ A ∧ B₀ ⊆ B ∧ Disjoint A B ∧
      ∀ S ∈ 𝒢, (A ∩ S).Nonempty ∧ (B ∩ S).Nonempty := by
  rcases 𝒢.eq_empty_or_nonempty with rfl | h𝒢ne
  · exact ⟨A₀, B₀, subset_rfl, subset_rfl, hdisj₀, fun _ h ↦ h.elim⟩
  let Idx : Type u := (continuum.{u}).ord.ToType
  have hIdx_card : #Idx = continuum.{u} := Cardinal.mk_ord_toType _
  have hIdx_init : ∀ a : Idx, #(Iio a) < continuum.{u} := fun a ↦ by
    have h : Cardinal.ord #Idx = typeLT Idx := by
      rw [hIdx_card, Ordinal.type_toType]
    simpa only [hIdx_card] using Cardinal.mk_Iio_lt a h
  have : Nonempty 𝒢 := h𝒢ne.to_subtype
  obtain ⟨f⟩ := (Cardinal.le_def 𝒢 Idx).mp (h𝒢card.trans_eq hIdx_card.symm)
  obtain ⟨e, he_inv⟩ := f.injective.hasLeftInverse
  have he : Function.Surjective e := he_inv.surjective
  let C : Idx → Set X := fun a ↦ (e a).val
  have hC : ∀ a : Idx, continuum.{u} ≤ #(C a) := fun a ↦ h𝒢size _ (e a).property
  have hseed : #(A₀ ∪ B₀ : Set X) < continuum.{u} :=
    ((hA₀.union hB₀).le_aleph0).trans_lt Cardinal.aleph0_lt_continuum
  have step : ∀ (a : Idx) (old : ∀ b, b < a → X × X),
      ∃ p : X × X, p.1 ∈ C a ∧ p.2 ∈ C a ∧ p.1 ≠ p.2 ∧
        p.1 ∉ A₀ ∪ B₀ ∧ p.2 ∉ A₀ ∪ B₀ ∧
        ∀ b (hb : b < a), p.1 ≠ (old b hb).1 ∧ p.1 ≠ (old b hb).2 ∧
          p.2 ≠ (old b hb).1 ∧ p.2 ≠ (old b hb).2 := by
    intro a old
    let M : Set X := (A₀ ∪ B₀) ∪
      (range (fun b : Iio a ↦ (old b b.property).1) ∪
        range (fun b : Iio a ↦ (old b b.property).2))
    have hM : #M < continuum.{u} := by
      refine (Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hseed ?_)
      exact (Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le
          (Cardinal.mk_range_le.trans_lt (hIdx_init a))
          (Cardinal.mk_range_le.trans_lt (hIdx_init a)))
    have hex {N : Set X} (hN : #N < continuum.{u}) : ∃ x ∈ C a, x ∉ N := by
      by_contra hn
      have hsub : C a ⊆ N := fun x hx ↦ by
        by_contra hxn
        exact hn ⟨x, hx, hxn⟩
      exact hN.not_ge ((hC a).trans (Cardinal.mk_le_mk_of_subset hsub))
    obtain ⟨x, hxC, hxM⟩ := hex hM
    have hM' : #(insert x M : Set X) < continuum.{u} :=
      Cardinal.mk_insert_le.trans_lt
        (Cardinal.add_one_lt_of_lt Cardinal.aleph0_lt_continuum.le hM)
    obtain ⟨y, hyC, hyM⟩ := hex hM'
    refine ⟨(x, y), hxC, hyC, fun hxy ↦ hyM (Or.inl hxy.symm),
      fun h ↦ hxM (Or.inl h), fun h ↦ hyM (Or.inr (Or.inl h)), fun b hb ↦ ?_⟩
    exact ⟨fun h ↦ hxM (Or.inr (Or.inl ⟨⟨b, hb⟩, h.symm⟩)),
      fun h ↦ hxM (Or.inr (Or.inr ⟨⟨b, hb⟩, h.symm⟩)),
      fun h ↦ hyM (Or.inr (Or.inr (Or.inl ⟨⟨b, hb⟩, h.symm⟩))),
      fun h ↦ hyM (Or.inr (Or.inr (Or.inr ⟨⟨b, hb⟩, h.symm⟩)))⟩
  let q : Idx → X × X := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq : ∀ a : Idx, (q a).1 ∈ C a ∧ (q a).2 ∈ C a ∧ (q a).1 ≠ (q a).2 ∧
      (q a).1 ∉ A₀ ∪ B₀ ∧ (q a).2 ∉ A₀ ∪ B₀ ∧
      ∀ b < a, (q a).1 ≠ (q b).1 ∧ (q a).1 ≠ (q b).2 ∧
        (q a).2 ≠ (q b).1 ∧ (q a).2 ≠ (q b).2 := fun a ↦ by
    have hfix : q a = (step a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step a (fun b _ ↦ q b)).choose_spec
  let A : Set X := A₀ ∪ range (fun a ↦ (q a).1)
  let B : Set X := B₀ ∪ range (fun a ↦ (q a).2)
  refine ⟨A, B, subset_union_left, subset_union_left, ?_, ?_⟩
  · refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨hdisj₀, ?_⟩,
      disjoint_union_right.mpr ⟨?_, ?_⟩⟩
    · refine Set.disjoint_left.mpr fun x hxA₀ ⟨a, ha⟩ ↦ ?_
      dsimp only at ha
      rw [← ha] at hxA₀
      exact (hq a).2.2.2.2.1 (Or.inl hxA₀)
    · refine Set.disjoint_left.mpr fun x ⟨a, ha⟩ hxB₀ ↦ ?_
      dsimp only at ha
      rw [← ha] at hxB₀
      exact (hq a).2.2.2.1 (Or.inr hxB₀)
    · refine Set.disjoint_left.mpr fun x ⟨a, ha⟩ ⟨b, hb⟩ ↦ ?_
      rcases lt_trichotomy a b with h | rfl | h
      · exact ((hq b).2.2.2.2.2 a h).2.2.1 (hb.trans ha.symm)
      · exact (hq a).2.2.1 (ha.trans hb.symm)
      · exact ((hq a).2.2.2.2.2 b h).2.1 (ha.trans hb.symm)
  · intro S hS
    obtain ⟨a, ha⟩ := he ⟨S, hS⟩
    have hCa : C a = S := congrArg Subtype.val ha
    exact ⟨⟨(q a).1, Or.inr ⟨a, rfl⟩, hCa ▸ (hq a).1⟩,
      ⟨(q a).2, Or.inr ⟨a, rfl⟩, hCa ▸ (hq a).2.1⟩⟩

omit [TopologicalSpace X] in
/-- Given a countable family of infinite sets in an infinite type, there exist disjoint
countable nondegenerate sets `A₀, B₀` both meeting every member of the family. -/
private theorem exists_disjoint_countable_transversals_of_countable_infinite
    [Infinite X] {ℱ : Set (Set X)} (hℱ : ℱ.Countable) (hinf : ∀ S ∈ ℱ, S.Infinite) :
    ∃ A₀ B₀ : Set X, Disjoint A₀ B₀ ∧ A₀.Countable ∧ B₀.Countable ∧
      ¬A₀.Subsingleton ∧ ¬B₀.Subsingleton ∧
      ∀ S ∈ ℱ, (A₀ ∩ S).Nonempty ∧ (B₀ ∩ S).Nonempty := by
  classical
  -- Start with four distinct points in `X` so both sets are nondegenerate.
  obtain ⟨x₁, x₂, hx₁₂⟩ := exists_pair_ne X
  have hpair_fin : ({x₁, x₂} : Set X).Finite := (Set.finite_singleton x₂).insert x₁
  obtain ⟨y₁, hy₁⟩ := hpair_fin.infinite_compl.nonempty
  obtain ⟨y₂, hy₂⟩ := (hpair_fin.insert y₁).infinite_compl.nonempty
  let baseA : Set X := {x₁, x₂}
  let baseB : Set X := {y₁, y₂}
  have hbaseA_fin : baseA.Finite := hpair_fin
  have hbaseB_fin : baseB.Finite := (Set.finite_singleton y₂).insert y₁
  have hbase_disj : Disjoint baseA baseB := by
    refine Set.disjoint_left.mpr fun z hza hzb ↦ ?_
    rcases hzb with rfl | rfl
    · exact hy₁ hza
    · exact hy₂ (Or.inr hza)
  have hy₁₂ : y₁ ≠ y₂ := fun h ↦ hy₂ (Or.inl h.symm)
  have hbaseA_ns : ¬baseA.Subsingleton := fun hs ↦
    hx₁₂ (hs (Or.inl rfl) (Or.inr rfl))
  have hbaseB_ns : ¬baseB.Subsingleton := fun hs ↦
    hy₁₂ (hs (Or.inl rfl) (Or.inr rfl))
  rcases ℱ.eq_empty_or_nonempty with rfl | hℱne
  · exact ⟨baseA, baseB, hbase_disj, hbaseA_fin.countable,
      hbaseB_fin.countable, hbaseA_ns, hbaseB_ns, fun _ h ↦ h.elim⟩
  obtain ⟨e, he⟩ := hℱ.exists_eq_range hℱne
  have he_inf : ∀ n : ℕ, (e n).Infinite := fun n ↦ hinf (e n) (he ▸ mem_range_self n)
  let base : Set X := baseA ∪ baseB
  have hbase_fin : base.Finite := hbaseA_fin.union hbaseB_fin
  let pick : ℕ → List (X × X) := Nat.rec [] fun n prev ↦
    let used : Set X := base ∪ {z | ∃ p ∈ prev, z = p.1 ∨ z = p.2}
    have hused_fin : used.Finite := by
      refine hbase_fin.union ?_
      have hsub : {z : X | ∃ p ∈ prev, z = p.1 ∨ z = p.2} ⊆
          ((prev.map Prod.fst).toFinset : Set X) ∪ ((prev.map Prod.snd).toFinset : Set X) := by
        rintro z ⟨p, hp, rfl | rfl⟩
        · exact Or.inl (Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩)))
        · exact Or.inr (Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩)))
      exact ((Finset.finite_toSet _).union (Finset.finite_toSet _)).subset hsub
    let a : X := ((he_inf n).sdiff hused_fin).nonempty.some
    let b : X := ((he_inf n).sdiff (hused_fin.insert a)).nonempty.some
    (a, b) :: prev
  have hpick_spec : ∀ n : ℕ,
      (∀ p ∈ pick n, p.1 ≠ p.2 ∧ p.1 ∉ base ∧ p.2 ∉ base) ∧
      (∀ p ∈ pick n, ∀ q ∈ pick n, p.1 ≠ q.2) ∧
      (∀ k < n, ∃ p ∈ pick n, p.1 ∈ e k ∧ p.2 ∈ e k) := by
    intro n
    induction n with
    | zero =>
      simp [pick]
    | succ n ih =>
      obtain ⟨ih1, ih2, ih3⟩ := ih
      let prev := pick n
      let used : Set X := base ∪ {z | ∃ p ∈ prev, z = p.1 ∨ z = p.2}
      have hused_fin : used.Finite := by
        refine hbase_fin.union ?_
        have hsub : {z : X | ∃ p ∈ prev, z = p.1 ∨ z = p.2} ⊆
            ((prev.map Prod.fst).toFinset : Set X) ∪ ((prev.map Prod.snd).toFinset : Set X) := by
          rintro z ⟨p, hp, rfl | rfl⟩
          · exact Or.inl
              (Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩)))
          · exact Or.inr
              (Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩)))
        exact ((Finset.finite_toSet _).union (Finset.finite_toSet _)).subset hsub
      let a : X := ((he_inf n).sdiff hused_fin).nonempty.some
      let b : X := ((he_inf n).sdiff (hused_fin.insert a)).nonempty.some
      have ha_mem : a ∈ e n \ used := ((he_inf n).sdiff hused_fin).nonempty.some_mem
      have hb_mem : b ∈ e n \ insert a used :=
        ((he_inf n).sdiff (hused_fin.insert a)).nonempty.some_mem
      have hab_ne : a ≠ b := fun h ↦ hb_mem.2 (Or.inl h.symm)
      have ha_base : a ∉ base := fun h ↦ ha_mem.2 (Or.inl h)
      have hb_base : b ∉ base := fun h ↦ hb_mem.2 (Or.inr (Or.inl h))
      have ha_prev : ∀ q ∈ prev, a ≠ q.2 := fun q hq h ↦
        ha_mem.2 (Or.inr ⟨q, hq, Or.inr h⟩)
      have hb_prev : ∀ p ∈ prev, p.1 ≠ b := fun p hp h ↦
        hb_mem.2 (Or.inr (Or.inr ⟨p, hp, Or.inl h.symm⟩))
      change (∀ p ∈ (a, b) :: prev, p.1 ≠ p.2 ∧ p.1 ∉ base ∧ p.2 ∉ base) ∧
        (∀ p ∈ (a, b) :: prev, ∀ q ∈ (a, b) :: prev, p.1 ≠ q.2) ∧
        (∀ k < n + 1, ∃ p ∈ (a, b) :: prev, p.1 ∈ e k ∧ p.2 ∈ e k)
      refine ⟨?_, ?_, ?_⟩
      · intro p hp
        rcases List.mem_cons.mp hp with rfl | hp'
        · exact ⟨hab_ne, ha_base, hb_base⟩
        · exact ih1 p hp'
      · intro p hp q hq
        rcases List.mem_cons.mp hp with rfl | hp' <;>
        rcases List.mem_cons.mp hq with rfl | hq'
        · exact hab_ne
        · exact ha_prev q hq'
        · exact hb_prev p hp'
        · exact ih2 p hp' q hq'
      · intro k hk
        rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
        · obtain ⟨p, hp, h1, h2⟩ := ih3 k hlt
          exact ⟨p, List.mem_cons_of_mem _ hp, h1, h2⟩
        · exact ⟨(a, b), List.mem_cons_self, ha_mem.1, hb_mem.1⟩
  have hpick_mono : ∀ {m n : ℕ}, m ≤ n → ∀ p ∈ pick m, p ∈ pick n := by
    intro m n hmn p hp
    induction hmn with
    | refl => exact hp
    | step _ ih => exact List.mem_cons_of_mem _ ih
  let A₀ : Set X := baseA ∪ ⋃ n : ℕ, {x | ∃ p ∈ pick n, x = p.1}
  let B₀ : Set X := baseB ∪ ⋃ n : ℕ, {x | ∃ p ∈ pick n, x = p.2}
  refine ⟨A₀, B₀, ?_, ?_, ?_, fun hs ↦ hbaseA_ns (hs.anti subset_union_left),
    fun hs ↦ hbaseB_ns (hs.anti subset_union_left), ?_⟩
  · refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨hbase_disj, ?_⟩,
      disjoint_union_right.mpr ⟨?_, ?_⟩⟩
    · refine Set.disjoint_left.mpr fun x hxa hxB ↦ ?_
      obtain ⟨n, p, hp, rfl⟩ := by simpa only [mem_iUnion, mem_ofPred_eq] using hxB
      exact (hpick_spec n).1 p hp |>.2.2 (Or.inl hxa)
    · refine Set.disjoint_left.mpr fun x hxA hxb ↦ ?_
      obtain ⟨n, p, hp, rfl⟩ := by simpa only [mem_iUnion, mem_ofPred_eq] using hxA
      exact (hpick_spec n).1 p hp |>.2.1 (Or.inr hxb)
    · refine Set.disjoint_left.mpr fun x hxA hxB ↦ ?_
      obtain ⟨m, p, hp, rfl⟩ := by simpa only [mem_iUnion, mem_ofPred_eq] using hxA
      obtain ⟨n, q, hq, heq⟩ := by simpa only [mem_iUnion, mem_ofPred_eq] using hxB
      let k := max m n
      exact (hpick_spec k).2.1 p (hpick_mono (le_max_left m n) p hp)
        q (hpick_mono (le_max_right m n) q hq) heq
  · refine hbaseA_fin.countable.union (countable_iUnion fun n ↦ ?_)
    have hsub : {x : X | ∃ p ∈ pick n, x = p.1} ⊆ ((pick n).map Prod.fst).toFinset := by
      rintro x ⟨p, hp, rfl⟩
      exact Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩))
    exact (Finset.finite_toSet _).countable.mono hsub
  · refine hbaseB_fin.countable.union (countable_iUnion fun n ↦ ?_)
    have hsub : {x : X | ∃ p ∈ pick n, x = p.2} ⊆ ((pick n).map Prod.snd).toFinset := by
      rintro x ⟨p, hp, rfl⟩
      exact Finset.mem_coe.mpr (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, rfl⟩))
    exact (Finset.finite_toSet _).countable.mono hsub
  · intro S hS
    rw [he] at hS
    obtain ⟨k, rfl⟩ := hS
    obtain ⟨p, hp, hp1, hp2⟩ := (hpick_spec (k + 1)).2.2 k (Nat.lt_succ_self k)
    refine ⟨⟨p.1, Or.inr (mem_iUnion.mpr ⟨k + 1, p, hp, rfl⟩), hp1⟩,
      ⟨p.2, Or.inr (mem_iUnion.mpr ⟨k + 1, p, hp, rfl⟩), hp2⟩⟩

/-- **ZFC structural obstruction for Polish biconnected spaces without a dispersion point:**
any nontrivial Polish biconnected space without a dispersion point must possess
uncountably many countably infinite closed separators. -/
theorem not_countable_setOf_countable_closedSeparator_of_polishSpace_biconnected_not_dispersion
    [PolishSpace X] [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X) :
    ¬({S : Set X | ClosedSeparator S ∧ S.Countable}).Countable := by
  intro hℱ
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  let ℱ : Set (Set X) := {S : Set X | ClosedSeparator S ∧ S.Countable}
  have hℱ_inf : ∀ S ∈ ℱ, S.Infinite := by
    rintro S ⟨⟨_, U, V, hU, hV, hUV, hUne, hVne, hcov⟩, _⟩ hfin
    have hconn : IsPreconnected Sᶜ :=
      isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd hfin
    obtain ⟨x, _, hxU, hxV⟩ := hconn U V hU hV (by rw [hcov])
      (hUne.mono fun z hz ↦ ⟨by rw [← hcov]; exact Or.inl hz, hz⟩)
      (hVne.mono fun z hz ↦ ⟨by rw [← hcov]; exact Or.inr hz, hz⟩)
    exact Set.disjoint_left.mp hUV hxU hxV
  obtain ⟨A₀, B₀, hdisj₀, hA₀, hB₀, hA₀ns, hB₀ns, hhit₀⟩ :=
    exists_disjoint_countable_transversals_of_countable_infinite hℱ hℱ_inf
  let 𝒢 : Set (Set X) := {S : Set X | ClosedSeparator S ∧ ¬S.Countable}
  have h𝒢card : #𝒢 ≤ continuum.{u} := by
    let f : 𝒢 → {S : Set X // IsClosed S} := fun S ↦ ⟨S.val, S.property.1.1⟩
    have hf : Function.Injective f := fun S T h ↦
      Subtype.ext (congrArg (Subtype.val : {S : Set X // IsClosed S} → Set X) h)
    exact (Cardinal.mk_le_of_injective hf).trans mk_closed_le_continuum
  have h𝒢size : ∀ S ∈ 𝒢, continuum.{u} ≤ #S := fun S hS ↦
    continuum_le_mk_of_isClosed_not_countable hS.1.1 hS.2
  obtain ⟨A, B, hA₀A, hB₀B, hdisj, hhit₁⟩ :=
    exists_disjoint_transversals_of_continuum_family hdisj₀ hA₀ hB₀ h𝒢card h𝒢size
  have hA_conn : IsPreconnected A := by
    refine isPreconnected_of_forall_closedSeparator_inter_nonempty fun S hS ↦ ?_
    by_cases hSc : S.Countable
    · exact ((hhit₀ S ⟨hS, hSc⟩).1).mono (inter_subset_inter_left S hA₀A)
    · exact (hhit₁ S ⟨hS, hSc⟩).1
  have hB_conn : IsPreconnected B := by
    refine isPreconnected_of_forall_closedSeparator_inter_nonempty fun S hS ↦ ?_
    by_cases hSc : S.Countable
    · exact ((hhit₀ S ⟨hS, hSc⟩).2).mono (inter_subset_inter_left S hB₀B)
    · exact (hhit₁ S ⟨hS, hSc⟩).2
  exact (BiconnectedSpace.subsingleton_or_subsingleton hA_conn hB_conn hdisj).elim
    (fun hs ↦ hA₀ns (hs.anti hA₀A)) (fun hs ↦ hB₀ns (hs.anti hB₀B))

/-- Every nontrivial Polish biconnected space admits a countable closed separator. -/
theorem exists_countable_closedSeparator_of_polishSpace_biconnected
    [PolishSpace X] [Nontrivial X] [BiconnectedSpace X] :
    ∃ S : Set X, ClosedSeparator S ∧ S.Countable := by
  by_cases hnd : HasDispersionPoint X
  · obtain ⟨p, hp⟩ := hnd.exists_point
    have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
    have : Infinite X := infinite_of_t1_nontrivial_preconnected
    have hnot_conn : ¬IsPreconnected ({p}ᶜ : Set X) := fun hc ↦ by
      obtain ⟨a, ha, b, hb, hab⟩ := (Set.finite_singleton p).infinite_compl.nontrivial
      exact hab (hp _ subset_rfl hc ha hb)
    obtain ⟨a, b, han, hbn, hab, hsep⟩ := exists_separatedPair hnot_conn
    have hdisj_nhds : Disjoint (𝓝ˢ a) (𝓝ˢ b) :=
      completely_normal hsep.2.symm hsep.1
    obtain ⟨U, hUa, V, hVb, hUV⟩ := Filter.disjoint_iff.mp hdisj_nhds
    obtain ⟨U₀, hU₀_open, haU₀, hU₀U⟩ := mem_nhdsSet_iff_exists.mp hUa
    obtain ⟨V₀, hV₀_open, hbV₀, hV₀V⟩ := mem_nhdsSet_iff_exists.mp hVb
    have hdisj₀ : Disjoint U₀ V₀ := hUV.mono hU₀U hV₀V
    let U₁ := U₀ \ {p}
    let V₁ := V₀ \ {p}
    have hU₁ : IsOpen U₁ := hU₀_open.sdiff isClosed_singleton
    have hV₁ : IsOpen V₁ := hV₀_open.sdiff isClosed_singleton
    have hcov : U₁ ∪ V₁ = ({p} : Set X)ᶜ := by
      ext z
      simp only [mem_union, Set.mem_sdiff, mem_singleton_iff, mem_compl_iff, U₁, V₁]
      constructor
      · rintro (⟨_, hzp⟩ | ⟨_, hzp⟩)
        · exact hzp
        · exact hzp
      · intro hzp
        have hzab : z ∈ a ∪ b := hab.symm ▸ hzp
        exact hzab.imp (fun h ↦ ⟨haU₀ h, hzp⟩) (fun h ↦ ⟨hbV₀ h, hzp⟩)
    refine ⟨{p}, ⟨isClosed_singleton, U₁, V₁, hU₁, hV₁,
      hdisj₀.mono sdiff_subset sdiff_subset, ?_, ?_, hcov⟩, countable_singleton p⟩
    · obtain ⟨x, hxa⟩ := han
      exact ⟨x, haU₀ hxa, fun h ↦ by have : x ∈ ({p}ᶜ : Set X) := hab ▸ Or.inl hxa; exact this h⟩
    · obtain ⟨y, hyb⟩ := hbn
      exact ⟨y, hbV₀ hyb, fun h ↦ by have : y ∈ ({p}ᶜ : Set X) := hab ▸ Or.inr hyb; exact this h⟩
  · have hunc :=
      not_countable_setOf_countable_closedSeparator_of_polishSpace_biconnected_not_dispersion hnd
    by_contra hnone
    push Not at hnone
    have hempty : {S : Set X | ClosedSeparator S ∧ S.Countable} = ∅ := by
      ext S
      simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      exact hnone S
    rw [hempty] at hunc
    exact hunc countable_empty

/-- Every nontrivial Polish biconnected space without a dispersion point admits a countably
infinite closed separator. -/
theorem exists_countablyInfinite_closedSeparator_of_polishSpace_biconnected_not_dispersion
    [PolishSpace X] [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X) :
    ∃ S : Set X, ClosedSeparator S ∧ S.Countable ∧ S.Infinite := by
  obtain ⟨S, hS, hSc⟩ := exists_countable_closedSeparator_of_polishSpace_biconnected (X := X)
  refine ⟨S, hS, hSc, ?_⟩
  intro hfin
  obtain ⟨_, U, V, hU, hV, hUV, hUne, hVne, hcov⟩ := hS
  have hconn : IsPreconnected Sᶜ :=
    isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd hfin
  obtain ⟨x, _, hxU, hxV⟩ := hconn U V hU hV (by rw [hcov])
    (hUne.mono fun z hz ↦ ⟨by rw [← hcov]; exact Or.inl hz, hz⟩)
    (hVne.mono fun z hz ↦ ⟨by rw [← hcov]; exact Or.inr hz, hz⟩)
  exact Set.disjoint_left.mp hUV hxU hxV

end PolishCountableSeparators

end TopologyByExample
