/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.CosetSpace
import TopologyByExample.OpenProblems.Resolved.TightBase
import TopologyByExample.OpenProblems.Resolved.UltrametricLength

/-!
# Compactifications of coset spaces that are countably tight at a point

Let `H` be a compact subgroup of a Hausdorff topological group `G`, and let `B` be a Hausdorff
compactification of the coset space `G/H` that has countable tightness at a point of `G/H`. Under
the generalized continuum hypothesis the space `G/H` is metrizable.

We show by induction on the cardinality of a subgroup `S` that the image of `S` in `G/H` has a
countable local base at the image of `1`. Otherwise the least cardinality `κ` of a local base has
countable cofinality, so it is a strong limit cardinal and at most the cardinality of `S`. Then some
fewer than `κ` neighbourhoods are not refined by countably many ones. Countable tightness gives a
smaller subgroup in which this can be seen, a contradiction.

This shows that the generalized continuum hypothesis implies the statements of TBE-OP-2420, a
problem of Arhangel'skii and van Mill, and of TBE-OP-0859, Open Problem 4.7.7 in *Topological Groups
and Related Structures* by Arhangel'skii and Tkachenko.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CosetCompactification

open CompactCosets TightBase

/-- Under the generalized continuum hypothesis an uncountable cardinal of countable cofinality is a
strong limit. -/
private theorem two_power_lt (hGCH : Cardinals.GCH.{0}) {κ : Cardinal.{0}} (hκ : ℵ₀ < κ)
    {s : ℕ → κ.ord.ToType} (hs : ∀ ξ, ∃ n, ξ ≤ s n) {ρ : Cardinal.{0}} (hρ : ρ < κ) :
    2 ^ ρ < κ := by
  rcases lt_or_ge ρ ℵ₀ with h | h
  · exact (power_lt_aleph0 (natCast_lt_aleph0 (n := 2)) h).trans hκ
  rw [hGCH ρ h]
  refine (Order.succ_le_of_lt hρ).lt_of_ne fun hne ↦ ?_
  have h1 (n : ℕ) : #(Iic (s n)) ≤ ρ := by
    have := mk_Iic_lt_ord hκ.le (s n)
    exact Order.lt_succ_iff.1 (this.trans_eq hne.symm)
  have h2 : ⋃ n, Iic (s n) = Set.univ := eq_univ_of_forall fun ξ ↦ mem_iUnion.2 (hs ξ)
  have h3 : κ ≤ ρ := by
    calc κ = #(⋃ n, Iic (s n)) := by rw [h2, mk_univ, mk_ord_toType]
      _ ≤ #ℕ * ⨆ n, #(Iic (s n)) := mk_iUnion_le _
      _ ≤ ℵ₀ * ρ := by
        rw [mk_nat]
        exact mul_le_mul' le_rfl (ciSup_le' h1)
      _ = ρ := aleph0_mul_eq h
  exact h3.not_gt hρ

section Main

variable {G Q B : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {H : Subgroup G}
  [TopologicalSpace Q] {q : G → Q} [TopologicalSpace B] [CompactSpace B] [T2Space B] {e : Q → B}

private theorem countable_base (hGCH : Cardinals.GCH.{0}) (hq : IsQuotientMap q)
    (hqH : ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) (hH : IsCompact (H : Set G))
    (he : IsEmbedding e) (ht : TightAt (e (q 1))) (S : Subgroup G) :
    ∃ V : ℕ → Set B, Base (e (q 1)) (e '' (q '' S)) V := by
  classical
  induction hμ : #S using WellFoundedLT.induction generalizing S with
  | ind μ ih =>
  let a := e (q 1)
  let T := e '' (q '' S)
  have haT : a ∈ T := ⟨_, ⟨1, S.one_mem, rfl⟩, rfl⟩
  -- the least cardinality of a base
  let 𝒦 : Set Cardinal.{0} := {κ | ∃ J : Type, #J = κ ∧ ∃ O : J → Set B, Base a T O}
  have h𝒦 : 𝒦.Nonempty := ⟨_, {W // W ∈ 𝓝 a}, rfl, Subtype.val, fun W ↦ W.property,
    fun W hW ↦ ⟨⟨W, hW⟩, inter_subset_left⟩⟩
  obtain ⟨J, hJ, O, hO⟩ := csInf_mem h𝒦
  have hmin (J' : Type) (hJ' : #J' < sInf 𝒦) (O' : J' → Set B) : ¬ Base a T O' := fun h ↦
    hJ'.not_ge (csInf_le' ⟨J', rfl, O', h⟩)
  generalize sInf 𝒦 = κ at hJ hmin
  rcases le_or_gt κ ℵ₀ with hκ | hκ
  · have : Countable J := mk_le_aleph0_iff.1 (hJ.trans_le hκ)
    have : Nonempty J := ⟨(hO.2 Set.univ univ_mem).choose⟩
    obtain ⟨f, hf⟩ := exists_surjective_nat J
    refine ⟨O ∘ f, fun n ↦ hO.1 _, fun W hW ↦ ?_⟩
    obtain ⟨j, hj⟩ := hO.2 W hW
    obtain ⟨n, rfl⟩ := hf j
    exact ⟨n, hj⟩
  exfalso
  obtain ⟨E⟩ := Cardinal.eq.1 ((mk_ord_toType κ).trans hJ.symm)
  replace hO : Base a T (O ∘ E) := ⟨fun ξ ↦ hO.1 _, fun W hW ↦ by
    obtain ⟨j, hj⟩ := hO.2 W hW
    exact ⟨E.symm j, by simpa using hj⟩⟩
  generalize O ∘ E = O at hO
  have hom : PiBase a T := fun J' V h1 h2 h3 ↦
    exists_base_of_piBase hq hqH he hH S V h1 h2 h3
  obtain ⟨s, hs⟩ := exists_cofinal haT hom ht hκ hO hmin
  -- the subgroup is not smaller than `κ`
  have hκS : κ ≤ #S := by
    by_contra! hlt
    have h1 : #T ≤ #S := mk_image_le.trans mk_image_le
    let J' := {A : Set T // ∃ W ∈ 𝓝 a, A = Subtype.val ⁻¹' W}
    have h2 : #J' < κ := by
      refine (mk_subtype_le _).trans_lt ?_
      rw [mk_set]
      exact two_power_lt hGCH hκ hs (h1.trans_lt hlt)
    choose W hW hWA using fun j : J' ↦ j.property
    refine hmin J' h2 W ⟨hW, fun U hU ↦ ⟨⟨_, U, hU, rfl⟩, fun x hx ↦ ?_⟩⟩
    have h3 := hWA ⟨_, U, hU, rfl⟩
    exact (Set.ext_iff.1 h3 ⟨x, hx.2⟩).2 hx.1
  -- a small family that is not refined by countably many neighbourhoods
  obtain ⟨n, hn⟩ : ∃ n, ¬ ∃ V : ℕ → Set B, (∀ k, V k ∈ 𝓝 a) ∧
      ∀ ξ ≤ s n, ∃ k, V k ∩ T ⊆ O ξ := by
    by_contra! hc
    choose V hV hVO using hc
    refine hmin (ℕ × ℕ) (by simpa using hκ) (fun p ↦ V p.1 p.2) ⟨fun p ↦ hV _ _, fun W hW ↦ ?_⟩
    obtain ⟨ξ, hξ⟩ := hO.2 W hW
    obtain ⟨n, hn⟩ := hs ξ
    obtain ⟨k, hk⟩ := hVO n ξ hn
    exact ⟨(n, k), fun x hx ↦ hξ ⟨hk hx, hx.2⟩⟩
  -- a smaller subgroup
  have hc (𝒜 : Set (Iic (s n))) : ∃ c : ℕ → S, a ∈ closure (T \ ⋂ ξ ∈ 𝒜, O ξ.val) →
      (∀ m, e (q (c m)) ∉ ⋂ ξ ∈ 𝒜, O ξ.val) ∧ a ∈ closure (range fun m ↦ e (q (c m))) := by
    by_cases h : a ∈ closure (T \ ⋂ ξ ∈ 𝒜, O ξ.val)
    · obtain ⟨C, hC, hCc, haC⟩ := ht _ h
      obtain ⟨c, rfl⟩ := hCc.exists_eq_range (closure_nonempty_iff.1 ⟨a, haC⟩)
      have h1 (m : ℕ) : ∃ x : S, e (q x) = c m := by
        obtain ⟨_, ⟨x, hx, rfl⟩, h⟩ := (hC (mem_range_self m)).1
        exact ⟨⟨x, hx⟩, h⟩
      choose x hx using h1
      refine ⟨x, fun _ ↦ ⟨fun m ↦ ?_, ?_⟩⟩
      · rw [hx]
        exact (hC (mem_range_self m)).2
      · simpa only [hx] using haC
    · exact ⟨fun _ ↦ 1, fun h' ↦ absurd h' h⟩
  choose c hc using hc
  let S' : Subgroup G := Subgroup.closure (range fun p : Set (Iic (s n)) × ℕ ↦ (c p.1 p.2 : G))
  have hS' : #S' < μ := by
    refine lt_of_lt_of_le ?_ (hκS.trans_eq hμ)
    refine (UltrametricLength.mk_closure_le _).trans_lt (max_lt (mk_range_le.trans_lt ?_) hκ)
    rw [mk_prod, lift_id, lift_id, mk_set, mk_nat]
    exact mul_lt_of_lt hκ.le (two_power_lt hGCH hκ hs (mk_Iic_lt_ord hκ.le _)) hκ
  obtain ⟨V, hV⟩ := ih _ hS' S' rfl
  -- the smaller subgroup shows that the family is refined
  let 𝒜 (k : ℕ) : Set (Iic (s n)) := {ξ | V k ∩ e '' (q '' S') ⊆ O ξ.val}
  have h1 (k : ℕ) : a ∉ closure (T \ ⋂ ξ ∈ 𝒜 k, O ξ.val) := fun h ↦ by
    obtain ⟨h2, h3⟩ := hc _ h
    obtain ⟨_, hy, m, rfl⟩ := mem_closure_iff_nhds.1 h3 _ (hV.1 k)
    refine h2 m (mem_iInter₂.2 fun ξ hξ ↦ hξ ⟨hy, _, ⟨_, ?_, rfl⟩, rfl⟩)
    exact Subgroup.subset_closure ⟨(𝒜 k, m), rfl⟩
  refine hn ⟨fun k ↦ (closure (T \ ⋂ ξ ∈ 𝒜 k, O ξ.val))ᶜ,
    fun k ↦ isClosed_closure.isOpen_compl.mem_nhds (h1 k), fun ξ hξ ↦ ?_⟩
  obtain ⟨k, hk⟩ := hV.2 _ (hO.1 ξ)
  refine ⟨k, fun x hx ↦ ?_⟩
  by_contra hxO
  exact hx.1 (subset_closure ⟨hx.2, fun h ↦ hxO (mem_iInter₂.1 h ⟨ξ, hξ⟩ hk)⟩)

private theorem metrizable (hGCH : Cardinals.GCH.{0}) (hq : IsQuotientMap q)
    (hqH : ∀ g₁ g₂ : G, q g₁ = q g₂ ↔ g₁⁻¹ * g₂ ∈ H) (hH : IsCompact (H : Set G))
    (he : IsEmbedding e) (ht : TightAt (e (q 1))) : MetrizableSpace Q := by
  have := he.t2Space
  obtain ⟨V, hV⟩ := countable_base hGCH hq hqH hH he ht ⊤
  refine metrizableSpace hq hqH hH ?_
  have h : (𝓝 (q 1)).HasBasis (fun _ : ℕ ↦ True) fun k ↦ e ⁻¹' V k := by
    refine ⟨fun U ↦ ?_⟩
    rw [he.nhds_eq_comap]
    constructor
    · intro hU
      obtain ⟨W, hW, hWU⟩ := mem_comap.1 hU
      obtain ⟨k, hk⟩ := hV.2 W hW
      refine ⟨k, trivial, fun x hx ↦ hWU (hk ⟨hx, x, ?_, rfl⟩)⟩
      simpa using hq.surjective x
    · rintro ⟨k, -, hk⟩
      exact mem_comap.2 ⟨_, hV.1 k, hk⟩
  exact h.isCountablyGenerated

end Main

/-- TBE-OP-2420: under the generalized continuum hypothesis a coset space of a compact subgroup is
metrizable if it has a Hausdorff compactification that is countably tight at one of its points. -/
public theorem op2420 (hGCH : Cardinals.GCH.{0}) :
    QagtPartQ2.ArhangelskiiCosetSpaceCompactificationCountableTightnessMetrizable := by
  intro G _ _ H Q _ q _ _ hH hq hqH B _ e _ _ he _ ⟨a, ha⟩
  obtain ⟨g, rfl⟩ := hq.surjective a
  refine metrizable (q := fun x ↦ q (g * x)) hGCH
    (hq.comp (Homeomorph.mulLeft g).isQuotientMap) (fun g₁ g₂ ↦ ?_) hH he ?_
  · rw [hqH]
    simp [mul_assoc]
  · have h : e (q (g * 1)) = e (q g) := by rw [mul_one]
    exact h ▸ ha

/-- TBE-OP-0859: under the generalized continuum hypothesis a Hausdorff topological group is
metrizable if it has a Hausdorff compactification that is countably tight at its points. -/
public theorem op0859 (hGCH : Cardinals.GCH.{0}) :
    ArhangelskiiTkachenkoGroups1.At477GroupCompactificationCountablyTightAtGroupPointsMetrizable :=
  fun G bG _ _ _ e _ _ _ _ he _ ht ↦
    metrizable (H := ⊥) (q := id) hGCH .id (fun g₁ g₂ ↦ by simp [inv_mul_eq_one])
      (by simp) he (ht 1)

end TopologyByExample.OpenProblems.Resolved.CosetCompactification
