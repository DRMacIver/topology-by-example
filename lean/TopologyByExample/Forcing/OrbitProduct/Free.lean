/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Centred
public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.HereditaryRows.FreeLimit
import TopologyByExample.Forcing.RandomFree.Preservation

/-!
# Compatibility in the finite free set forcing

Thin the finite parts to a common root, listing the promises and the sets of predecessors
of the new points in a fixed finite number of columns. Along an ultrafilter, the limit of
a column is bounded for the relation, since each of its finite parts occurs together in
some row. By thinness the limits are countable. Thus any sufficiently late petal misses
the limits, and almost every subsequent row can be combined with it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel FreePoset Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S R e s t F H ρ U K J Z : ZFSet.{u}} {𝒰 : Ultrafilter ZFSet.{u}}

local notation "W" => aleph1In V

/-- The limit of a column is bounded. -/
private theorem limit (hu : IsUniformUltrafilterIn V U) (he : ∀ X ∈ U, ∀ᶠ ξ in 𝒰, ξ ∈ X)
    (hk : K ∈ U) {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 V P)
    (h : ∀ i ∈ K, ∃ z ∈ boundedSets V S, ∀ α, P i α → α ∈ z) :
    ∃ z ∈ boundedSets V S, ∀ α ∈ W, α ∉ z → ∀ᶠ i in 𝒰, ¬ P i α := by
  have hw := aleph1In_mem (M := V)
  have hv := hu.mem
  let z := ZFSet.sep (fun α ↦ ∃ X ∈ U, ∀ i ∈ X, P i α) W
  have hz : z ∈ V := sep_mem_of_definable (by zfdef [hp]) hw
  refine ⟨z, mem_boundedSets.mpr ⟨hz, ZFSet.sep_subset, ?_⟩, ?_⟩
  · intro c hc hcz hcf
    have hall : ∀ᶠ i in 𝒰, ∀ α ∈ c, P i α := by
      refine (eventually_all_finite hcf).mpr fun α hα ↦ ?_
      obtain ⟨-, X, hx, ht⟩ := ZFSet.mem_sep.mp (hcz hα)
      exact (he _ hx).mono ht
    obtain ⟨i, hi, hi'⟩ := ((he _ hk).and hall).exists
    obtain ⟨y, hy, hsub⟩ := h i hi
    exact (mem_boundedSets.mp hy).2.2 c hc (fun α hα ↦ hsub _ (hi' α hα)) hcf
  intro α hα hn
  have hv' := trans hw hα
  have hm : ZFSet.sep (fun i ↦ P i α) W ∈ V := sep_mem_of_definable (by zfdef [hp]) hw
  rcases hu.ultra _ hm ZFSet.sep_subset with h | h
  · exact (hn (ZFSet.mem_sep.mpr ⟨hα, _, h, fun _ hx ↦ (ZFSet.mem_sep.mp hx).2⟩)).elim
  exact (he _ h).mono fun _ hx hi ↦
    (ZFSet.mem_sdiff.mp hx).2 (ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sdiff.mp hx).1, hi⟩)

/-- How far the petals must start for every column to miss them almost everywhere. -/
private theorem threshold {Q : ZFSet.{u}} (hs : Thin V S) (hu : IsUniformUltrafilterIn V U)
    (he : ∀ X ∈ U, ∀ᶠ ξ in 𝒰, ξ ∈ X) (hk : K ∈ U) (k : ℕ) (hq : Q ∈ V)
    (h : ∀ i ∈ K, ∀ l, ∃ z ∈ boundedSets V S, ∀ α, ZFSet.pair (ZFSet.pair i (zfNat l)) α ∈ Q →
      α ∈ z) :
    ∃ δ ∈ W, ∀ α ∈ W, δ ∈ α → ∀ᶠ i in 𝒰, ∀ l < k,
      ZFSet.pair (ZFSet.pair i (zfNat l)) α ∉ Q := by
  have aux (l : ℕ) := limit (S := S) hu he hk
    (P := fun i α ↦ ZFSet.pair (ZFSet.pair i (zfNat l)) α ∈ Q)
    (by have := trans (omega_mem (M := V)) (zfNat_mem_omega l); zfdef) (fun i hi ↦ h i hi l)
  choose z hz hl using aux
  obtain ⟨F, hf, hm⟩ := exists_mem_finSubsetsIn (boundedSets_mem hs.mem)
    ((Set.finite_Iio k).image z) (fun _ h ↦ by obtain ⟨l, _, rfl⟩ := h; exact hz l)
  obtain ⟨δ, hδ, hd⟩ := hs.exists_bound hf empty_mem_freeParts
  refine ⟨δ, hδ, fun α hα hδα ↦ (eventually_all_finite (Set.finite_Iio k)).mpr fun l hlk ↦ ?_⟩
  exact hl l α hα fun hx ↦ ZFSet.mem_asymm hδα (hd α (.inr ⟨_, (hm _).mpr ⟨l, hlk, rfl⟩, hx⟩))

/-- The later petal is above the earlier promises and the earlier petal misses the later
promises and predecessor sets. Then the union is a common extension. -/
private theorem combine (hS : Thin V S) (hs : s ∈ freeParts V S) (hf : F ∈ promises V S)
    (ht : t ∈ freeParts V S) (hh : H ∈ promises V S) (hrs : ρ ⊆ s) (hrt : ρ ⊆ t)
    {δ : ZFSet.{u}} (hd : ∀ α, (α ∈ s ∨ ∃ z ∈ F, α ∈ z) → α ∈ δ)
    (hnew : ∀ α ∈ t, α ∉ ρ → δ ∈ α)
    (hold : ∀ α ∈ s, α ∉ ρ → ¬((∃ y ∈ H, α ∈ y) ∨ ∃ β ∈ t, β ∉ ρ ∧ ZFSet.pair α β ∈ S)) :
    s ∪ t ∈ freeParts V S ∧ F ∪ H ∈ promises V S ∧ FLe (s ∪ t) (F ∪ H) s F ∧
      FLe (s ∪ t) (F ∪ H) t H := by
  obtain ⟨hsV, hsW, hsf, hs'⟩ := mem_freeParts.mp hs
  obtain ⟨htV, htW, htf, ht'⟩ := mem_freeParts.mp ht
  refine ⟨mem_freeParts.mpr ⟨union_mem hsV htV, fun _ h ↦ (ZFSet.mem_union.mp h).elim
    (hsW ·) (htW ·), (hsf.union htf).subset fun _ h ↦ ZFSet.mem_union.mp h, ?_⟩,
    union_mem_finSubsetsIn (boundedSets_mem hS.mem) hf hh,
    ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ h ↦ ZFSet.mem_union.mpr (.inl h), ?_⟩,
    ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ h ↦ ZFSet.mem_union.mpr (.inr h), ?_⟩⟩
  · intro α hα β hβ hαβ
    by_cases has : α ∈ s <;> by_cases hbs : β ∈ s
    · exact hs' α has β hbs hαβ
    · have hbt := (ZFSet.mem_union.mp hβ).resolve_left hbs
      by_cases har : α ∈ ρ
      · exact ht' α (hrt har) β hbt hαβ
      exact fun h ↦ hold α has har (.inr ⟨β, hbt, fun h ↦ hbs (hrs h), h⟩)
    · have hat := (ZFSet.mem_union.mp hα).resolve_left has
      exact (ZFSet.mem_asymm (hd β (.inl hbs)) (mem_aleph1In_trans (hsW hbs)
        (hnew α hat fun h ↦ has (hrs h)) hαβ)).elim
    · exact ht' α ((ZFSet.mem_union.mp hα).resolve_left has) β
        ((ZFSet.mem_union.mp hβ).resolve_left hbs) hαβ
  · intro α hα hn z hz h
    exact ZFSet.mem_asymm (hd α (.inr ⟨z, hz, h⟩))
      (hnew α ((ZFSet.mem_union.mp hα).resolve_left hn) fun h ↦ hn (hrs h))
  intro α hα hn z hz h
  exact hold _ ((ZFSet.mem_union.mp hα).resolve_right hn) (fun h ↦ hn (hrt h)) (.inl ⟨z, hz, h⟩)

/-- The promise set may come from a smaller model. The argument only needs
bounded promises and closure under pairwise unions. -/
theorem free {P : ZFSet.{u}} (hs : Thin V S) (he : e ∈ V)
    (hc : IsCopy (freeParts V S) P R W e)
    (hp : P ∈ V) (hsubP : P ⊆ promises V S) (huP : ∀ p ∈ P, ∀ q ∈ P, p ∪ q ∈ P)
    (hj : J ∈ V) (hsub : J ⊆ W) (hu : IsCofinalAleph1In V J)
    (hz : Z ∈ V) (hf : ZFSet.IsFunc J W Z) :
    ∃ K ∈ V, K ⊆ J ∧ IsCofinalAleph1In V K ∧
      Large V K fun i j ↦ Meet W R (apply Z i) (apply Z j) := by
  have hparts := freeParts_mem hs.mem
  obtain ⟨a, ha, haf, hab'⟩ := exists_selector_of_definable hj hparts
    (P := fun i s ↦ ∃ F ∈ P, ZFSet.pair (apply Z i) (ZFSet.pair s F) ∈ e) (by zfdef)
    fun i hi ↦ hc.total _ (apply_mem_codomain hf hi)
  obtain ⟨b, hb, hbf, hab⟩ := exists_selector_of_definable hj hp
    (P := fun i F ↦ ZFSet.pair (apply Z i) (ZFSet.pair (apply a i) F) ∈ e) (by zfdef) hab'
  obtain ⟨K, hk, hkj, hku, ρ, -, hr, hlate, k, Q, hq, hqb, hqc⟩ :=
    exists_uniform hs hj hsub hu ha hb haf (isFunc_mono hbf hsubP)
  have ha' {i} (hi : i ∈ K) := apply_mem_codomain haf (hkj hi)
  have hb' {i} (hi : i ∈ K) := apply_mem_codomain hbf (hkj hi)
  refine ⟨K, hk, hkj, hku, fun U hU hK 𝒰 h𝒰 ↦ ?_⟩
  obtain ⟨δ, hδ, hmiss⟩ := threshold hs hU h𝒰 hK k hq hqb
  obtain ⟨γ, hγ, hl⟩ := hlate δ hδ
  filter_upwards [h𝒰 _ hK, h𝒰 _ (RandomFree.tail hU hγ)] with i hi hiγ
  have hmi : ∀ᶠ j in 𝒰, ∀ α ∈ apply a i, α ∉ ρ → ∀ l < k,
      ZFSet.pair (ZFSet.pair j (zfNat l)) α ∉ Q := by
    obtain ⟨-, haw, hfin, -⟩ := mem_freeParts.mp (ha' hi)
    refine (eventually_all_finite hfin).mpr fun α hα ↦ ?_
    by_cases h : α ∈ ρ
    · exact Eventually.of_forall fun _ hn ↦ (hn h).elim
    exact (hmiss α (haw hα) (hl i hi (ZFSet.mem_sep.mp hiγ).2 _ hα h)).mono fun _ ht _ ↦ ht
  obtain ⟨δ', hδ', hd⟩ := hs.exists_bound (hsubP (hb' hi)) (ha' hi)
  obtain ⟨γ', hγ', hl'⟩ := hlate δ' hδ'
  filter_upwards [h𝒰 _ hK, h𝒰 _ (RandomFree.tail hU hγ'), hmi] with j hja hjγ hmi
  obtain ⟨h₁, -, h₃, h₄⟩ := combine hs (ha' hi) (hsubP (hb' hi)) (ha' hja) (hsubP (hb' hja))
    (hr _ hi) (hr _ hja) hd (hl' _ hja (ZFSet.mem_sep.mp hjγ).2) fun α hα hn h ↦ by
      obtain ⟨l, hl, h⟩ := hqc j hja α ((mem_freeParts.mp (ha' hi)).2.1 hα) h
      exact hmi α hα hn l hl h
  have h₂ := huP _ (hb' hi) _ (hb' hja)
  obtain ⟨p, hp, hp'⟩ := hc.surj _ h₁ _ h₂
  exact ⟨p, hp, (hc.le_iff _ hp _ (apply_mem_codomain hf (hkj hi)) _ h₁ _ (ha' hi) _ h₂ _
    (hb' hi) hp' (hab i (hkj hi))).mpr h₃,
    (hc.le_iff _ hp _ (apply_mem_codomain hf (hkj hja)) _ h₁ _ (ha' hja) _ h₂ _
      (hb' hja) hp' (hab j (hkj hja))).mpr h₄⟩

end TopologyByExample.Forcing.OrbitProduct
