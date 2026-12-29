/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointFamilies.Internal
public import TopologyByExample.Forcing.FreePoints.Traces
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Point families at the stages of an iteration

Consider a countable support iteration of proper posets of length `ω₂` with the `ℵ₂`-chain
condition and CH at all proper initial stages. A point family of the last model contains one at a
stage of uncountable cofinality in any reaching set. If each such family has an uncountable free
set of points in the last model, then every point family of the last model has one. Nothing is
assumed about the size of the power set of `ω₁`.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration StageReflect MillerReflect

/-- The set `v` consists of the pairs `p` such that `(k, p)` belongs to `x`. -/
private def Slice (x k v : ZFSet.{u}) : Prop := ∀ p ∈ natPairs, p ∈ v ↔ ZFSet.pair k p ∈ x

/-- The set `A` is the row of `v` with number `i`. -/
private def IsRow (v i A : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, j ∈ A ↔ ZFSet.pair i j ∈ v

private def Test₂ (T : ZFSet.{u}) (W : ZFSet.{u} → ZFSet.{u} → Prop) (x α : ZFSet.{u}) : Prop :=
  (∀ k ∈ ZFSet.omega, ∃ v ∈ T, Slice x k v) → ∃ t ∈ T, W t α ∧ ∀ n ∈ ZFSet.omega,
    ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, i ∈ k ∧ ∃ y ∈ T, Slice x k y ∧
      NearIn y fun j ↦ ZFSet.pair n j ∈ t

private def Test₃ (T F : ZFSet.{u}) (W : ZFSet.{u} → ZFSet.{u} → Prop) (x α : ZFSet.{u}) : Prop :=
  ∀ v ∈ T, Slice x ∅ v → ∃ n ∈ ZFSet.omega, ∃ A ∈ F, W A α ∧
    ∀ s ∈ T, NearIn s (· ∈ A) ∨ NearIn s fun j ↦ ZFSet.pair n j ∉ v

private def Test₄ (T F P : ZFSet.{u}) (W : ZFSet.{u} → ZFSet.{u} → Prop) (x α : ZFSet.{u}) :
    Prop :=
  ∀ v ∈ P, Slice x ∅ v → (∀ i ∈ ZFSet.omega, ∃ A ∈ F, IsRow v i A) →
    ∃ t ∈ T, W t α ∧ ∀ i ∈ ZFSet.omega, ∀ A ∈ F, IsRow v i A → ¬ NearIn t (· ∈ A)

section

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T F P : ZFSet.{u}}
  {W W' : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem slice_def : Definable3 N Slice := by
  have h := natPairs_mem (V := N)
  unfold Slice
  zfdef

private theorem test₂_def (hT : T ∈ N) (hW : Definable2 N W) : Definable2 N (Test₂ T W) := by
  have h := slice_def (N := N)
  unfold Test₂ NearIn
  zfdef [h, hW]

private theorem test₃_def (hT : T ∈ N) (hF : F ∈ N) (hW : Definable2 N W) :
    Definable2 N (Test₃ T F W) := by
  have h := slice_def (N := N)
  unfold Test₃ NearIn
  zfdef [h, hW]

private theorem test₄_def (hT : T ∈ N) (hF : F ∈ N) (hP : P ∈ N) (hW : Definable2 N W) :
    Definable2 N (Test₄ T F P W) := by
  have h := slice_def (N := N)
  unfold Test₄ NearIn IsRow
  zfdef [h, hW]

omit [TransitiveModel N] in
private theorem slice_unique {x k v v' : ZFSet.{u}} (hv : v ⊆ natPairs) (hv' : v' ⊆ natPairs)
    (h : Slice x k v) (h' : Slice x k v') : v = v' :=
  ZFSet.ext fun p ↦ ⟨fun hp ↦ (h' p (hv hp)).mpr ((h p (hv hp)).mp hp),
    fun hp ↦ (h p (hv' hp)).mpr ((h' p (hv' hp)).mp hp)⟩

omit [TransitiveModel N] in
private theorem row_unique {v i A A' : ZFSet.{u}} (hA : A ⊆ ZFSet.omega) (hA' : A' ⊆ ZFSet.omega)
    (h : IsRow v i A) (h' : IsRow v i A') : A = A' :=
  ZFSet.ext fun p ↦ ⟨fun hp ↦ (h' p (hA hp)).mpr ((h p (hA hp)).mp hp),
    fun hp ↦ (h p (hA' hp)).mpr ((h' p (hA' hp)).mp hp)⟩

private theorem isFunc_pairSep {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}}
    (h : ∀ a ∈ A, ∃ b ∈ B, R a b) (hu : ∀ a ∈ A, ∀ b ∈ B, ∀ b' ∈ B, R a b → R a b' → b = b') :
    ZFSet.IsFunc A B (ZFSet.pairSep R A B) := by
  refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨b, hb, hr⟩ := h a ha
    refine ⟨b, pair_mem_pairSep.mpr ⟨ha, hb, hr⟩, fun b' hb' ↦ ?_⟩
    obtain ⟨-, hb', hr'⟩ := pair_mem_pairSep.mp hb'
    exact hu a ha b' hb' b hb hr' hr

/-- In a model with a point family each test holds for some `α`. -/
private theorem exists_tests (hT : T ∈ N) (hF : F ∈ N) (h : IsPointFamilyIn N T F)
    {κ : ZFSet.{u}} (hκ : ∃ β, β ∈ κ) (hW : ∀ t ∈ T, ∃ β ∈ κ, W t β)
    (hW' : ∀ A ∈ F, ∃ β ∈ κ, W' A β) (x : ZFSet.{u}) (hx : x ∈ N) :
    (∃ β ∈ κ, Test₂ T W x β) ∧ (∃ β ∈ κ, Test₃ T F W' x β) ∧
      ∃ β ∈ κ, Test₄ T F (powersetIn N natPairs) W x β := by
  obtain ⟨β₀, hβ₀⟩ := hκ
  have hsd {x : ZFSet.{u}} (hx : x ∈ N) : Definable2 N (Slice x) := by
    have h := slice_def (N := N)
    zfdef [h]
  refine ⟨?_, ?_, ?_⟩
  · by_cases hc : ∀ k ∈ ZFSet.omega, ∃ v ∈ T, Slice x k v
    · have hs : ZFSet.pairSep (Slice x) ZFSet.omega T ∈ N :=
        pairSep_mem (hsd hx) omega_mem hT
      obtain ⟨t, ht, hcl⟩ := h.cluster _ hs (isFunc_pairSep hc fun _ _ b hb b' hb' ↦
        slice_unique (h.subset b hb) (h.subset b' hb'))
      obtain ⟨β, hβ, hw⟩ := hW t ht
      refine ⟨β, hβ, fun _ ↦ ⟨t, ht, hw, fun n hn i hi ↦ ?_⟩⟩
      obtain ⟨k, hk, hik, y, hy, hky, hn⟩ := hcl n hn i hi
      exact ⟨k, hk, hik, y, hy, (pair_mem_pairSep.mp hky).2.2, hn⟩
    · exact ⟨β₀, hβ₀, fun h ↦ (hc h).elim⟩
  · by_cases hc : ∃ v ∈ T, Slice x ∅ v
    · obtain ⟨v, hv, hxv⟩ := hc
      obtain ⟨n, hn, A, hA, hs⟩ := h.separated v hv
      obtain ⟨β, hβ, hw⟩ := hW' A hA
      refine ⟨β, hβ, fun v' hv' hxv' ↦ ?_⟩
      obtain rfl := slice_unique (h.subset v hv) (h.subset v' hv') hxv hxv'
      exact ⟨n, hn, A, hA, hw, hs⟩
    · exact ⟨β₀, hβ₀, fun v hv h ↦ (hc ⟨v, hv, h⟩).elim⟩
  · by_cases hc : ∃ v ∈ powersetIn N natPairs, Slice x ∅ v ∧ ∀ i ∈ ZFSet.omega, ∃ A ∈ F, IsRow v i A
    · obtain ⟨v, hv, hxv, hr⟩ := hc
      obtain ⟨hvN, hvZ⟩ := (mem_powersetIn natPairs_mem).mp hv
      have hd : Definable2 N (IsRow v) := by
        unfold IsRow
        zfdef
      obtain ⟨t, ht, hn⟩ := h.not_covered _ (pairSep_mem hd omega_mem hF)
        (isFunc_pairSep hr fun _ _ b hb b' hb' ↦
          row_unique (h.subset_omega b hb) (h.subset_omega b' hb'))
      obtain ⟨β, hβ, hw⟩ := hW t ht
      refine ⟨β, hβ, fun v' hv' hxv' _ ↦ ⟨t, ht, hw, fun i hi A hA hiA ↦ ?_⟩⟩
      obtain rfl := slice_unique hvZ ((mem_powersetIn natPairs_mem).mp hv').2 hxv hxv'
      exact hn i hi A hA (pair_mem_pairSep.mpr ⟨hi, hA, hiA⟩)
    · exact ⟨β₀, hβ₀, fun v hv h h' ↦ (hc ⟨v, hv, h, h'⟩).elim⟩

/-- The members of a point family of a model, and of its cover, which belong to a closed smaller
model form a point family there. -/
private theorem isPointFamilyIn_of_tests {K : Set ZFSet.{u}} [TransitiveModel K] (hKN : K ⊆ N)
    (h : IsPointFamilyIn N T F) {T' F' α : ZFSet.{u}} (hT' : T' ∈ K) (hF' : F' ∈ K)
    (hmT : ∀ t, t ∈ T' ↔ t ∈ T ∧ W t α) (hmF : ∀ A, A ∈ F' ↔ A ∈ F ∧ W' A α)
    (h1 : ∃ t ∈ T, W t α)
    (ht : ∀ x ∈ K, x ⊆ ZFSet.prod ZFSet.omega natPairs →
      Test₂ T W x α ∧ Test₃ T F W' x α ∧ Test₄ T F (powersetIn N natPairs) W x α) :
    IsPointFamilyIn K T' F' := by
  have hZ := natPairs_mem (V := K)
  have hw := omega_mem (M := K)
  have hT {t : ZFSet.{u}} (ht : t ∈ T') : t ∈ T := ((hmT t).mp ht).1
  have hF {A : ZFSet.{u}} (hA : A ∈ F') : A ∈ F := ((hmF A).mp hA).1
  have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  -- A set whose slice at zero is given.
  have hsl (v : ZFSet.{u}) (hv : v ∈ K) (hvZ : v ⊆ natPairs) :
      ∃ x ∈ K, x ⊆ ZFSet.prod ZFSet.omega natPairs ∧ Slice x ∅ v := by
    refine ⟨ZFSet.prod {∅} v, prod_mem (singleton_mem (empty_mem K)) hv, fun z hz ↦ ?_,
      fun p _ ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mp ha ▸ h0, hvZ hb⟩
    · rw [ZFSet.pair_mem_prod, ZFSet.mem_singleton]
      exact (and_iff_right rfl).symm
  constructor
  · exact fun t ht ↦ h.subset t (hT ht)
  · exact fun A hA ↦ h.subset_omega A (hF hA)
  · obtain ⟨t, ht, hw⟩ := h1
    exact ⟨t, (hmT t).mpr ⟨ht, hw⟩⟩
  · exact fun t ht ↦ h.antitone t (hT ht)
  · exact fun t ht ↦ h.row_nonempty t (hT ht)
  · intro s hs hsf
    let x := ZFSet.pairSep (fun k p ↦ ∃ y ∈ T', ZFSet.pair k y ∈ s ∧ p ∈ y) ZFSet.omega natPairs
    have hxK : x ∈ K := pairSep_mem (by zfdef) hw hZ
    have hx {k y : ZFSet.{u}} (hky : ZFSet.pair k y ∈ s) : Slice x k y := fun p hp ↦ by
      obtain ⟨hk, hy⟩ := ZFSet.pair_mem_prod.mp (hsf.1 hky)
      refine ⟨fun h ↦ pair_mem_pairSep.mpr ⟨hk, hp, y, hy, hky, h⟩, fun h ↦ ?_⟩
      obtain ⟨-, -, y', -, hky', h⟩ := pair_mem_pairSep.mp h
      exact (hsf.2 k hk).unique hky' hky ▸ h
    obtain ⟨t, ht, hwt, hcl⟩ := (ht x hxK fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩).1 fun k hk ↦ by
        obtain ⟨y, hky, -⟩ := hsf.2 k hk
        exact ⟨y, hT (ZFSet.pair_mem_prod.mp (hsf.1 hky)).2, hx hky⟩
    refine ⟨t, (hmT t).mpr ⟨ht, hwt⟩, fun n hn i hi ↦ ?_⟩
    obtain ⟨k, hk, hik, y, hy, hxy, hny⟩ := hcl n hn i hi
    obtain ⟨y', hky', -⟩ := hsf.2 k hk
    have hy' := (ZFSet.pair_mem_prod.mp (hsf.1 hky')).2
    obtain rfl := slice_unique (h.subset y hy) (h.subset y' (hT hy')) hxy (hx hky')
    exact ⟨k, hk, hik, y, hy', hky', hny⟩
  · intro t htT
    have htK := trans hT' htT
    obtain ⟨x, hx, hxs, hxt⟩ := hsl t htK (h.subset t (hT htT))
    obtain ⟨n, hn, A, hA, hwA, hs⟩ := (ht x hx hxs).2.1 t (hT htT) hxt
    exact ⟨n, hn, A, (hmF A).mpr ⟨hA, hwA⟩, fun s hs' ↦ hs s (hT hs')⟩
  · intro a ha haf
    let v := ZFSet.pairSep (fun i j ↦ ∃ A ∈ F', ZFSet.pair i A ∈ a ∧ j ∈ A) ZFSet.omega ZFSet.omega
    have hvK : v ∈ K := pairSep_mem (by zfdef) hw hw
    have hvZ : v ⊆ natPairs := fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    have hv {i A : ZFSet.{u}} (hiA : ZFSet.pair i A ∈ a) : IsRow v i A := fun j hj ↦ by
      obtain ⟨hi, hA⟩ := ZFSet.pair_mem_prod.mp (haf.1 hiA)
      refine ⟨fun h ↦ pair_mem_pairSep.mpr ⟨hi, hj, A, hA, hiA, h⟩, fun h ↦ ?_⟩
      obtain ⟨-, -, A', -, hiA', h⟩ := pair_mem_pairSep.mp h
      exact (haf.2 i hi).unique hiA' hiA ▸ h
    obtain ⟨x, hx, hxs, hxv⟩ := hsl v hvK hvZ
    obtain ⟨t, htT, hwt, hn⟩ := (ht x hx hxs).2.2 v
      ((mem_powersetIn natPairs_mem).mpr ⟨hKN hvK, hvZ⟩) hxv fun i hi ↦ by
        obtain ⟨A, hiA, -⟩ := haf.2 i hi
        exact ⟨A, hF (ZFSet.pair_mem_prod.mp (haf.1 hiA)).2, hv hiA⟩
    exact ⟨t, (hmT t).mpr ⟨htT, hwt⟩, fun i hi A hA hiA ↦ hn i hi A (hF hA) (hv hiA)⟩

end

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Point families at the stages.** Every point family of the last model contains a point family
of a stage of uncountable cofinality in any given reaching set. -/
theorem exists_isPointFamilyIn_stage_on (hAll : CHStages S)
    (hG : IsGeneric (full S) G) {R : ZFSet.{u}}
    (hR : TrivialGluing.Reaching (finalModel hG).carrier R)
    {T F : ZFSet.{u}} (hT : T ∈ (finalModel hG).carrier)
    (hF : F ∈ (finalModel hG).carrier) (h : IsPointFamilyIn (finalModel hG).carrier T F) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, α ∈ R ∧ CountablyBounded (finalModel hG).carrier α ∧
      ∃ T' ∈ (stage hG hα).carrier, ∃ F' ∈ (stage hG hα).carrier, T' ⊆ T ∧ F' ⊆ F ∧
        IsPointFamilyIn (stage hG hα).carrier T' F' := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hZ := natPairs_mem (V := M.carrier)
  have h3 : ZFSet.prod ZFSet.omega natPairs ∈ M.carrier := prod_mem hw hZ
  have h3c : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega natPairs) :=
    isCountableIn_prod hw hZ (hasInjectionIn_refl hw) hasInjectionIn_omega_prod_omega
  have hfin := ground_subset hG
  obtain ⟨W, hWd, hWm, hWe, hWs⟩ :=
    exists_trace_of_chStages hG hAll hZ hasInjectionIn_omega_prod_omega hT
  obtain ⟨W', hWd', hWm', hWe', hWs'⟩ :=
    exists_trace_of_chStages hG hAll hw (hasInjectionIn_refl hw) hF
  have hmax (β γ : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier) (hγ : γ ∈ aleph2In M.carrier) :
      ∃ δ ∈ aleph2In M.carrier, β ⊆ δ ∧ γ ⊆ δ := by
    have hβo := isOrdinal_aleph2In.mem hβ
    have hγo := isOrdinal_aleph2In.mem hγ
    rcases hβo.mem_trichotomous hγo with hl | rfl | hl
    · exact ⟨γ, hγ, hγo.isTransitive _ hl, fun _ h ↦ h⟩
    · exact ⟨β, hβ, fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨β, hβ, fun _ h ↦ h, hβo.isTransitive _ hl⟩
  have hP := powersetIn_mem (natPairs_mem (V := (finalModel hG).carrier))
  have hm₁ {β γ : ZFSet.{u}} (hs : β ⊆ γ) : (∃ t ∈ T, W t β) → ∃ t ∈ T, W t γ :=
    fun ⟨t, ht, h⟩ ↦ ⟨t, ht, hWm t β γ hs h⟩
  have hm₂ {x β γ : ZFSet.{u}} (hs : β ⊆ γ) (h : Test₂ T W x β) : Test₂ T W x γ := fun h' ↦
    let ⟨t, ht, hw, hr⟩ := h h'
    ⟨t, ht, hWm t β γ hs hw, hr⟩
  have hm₃ {x β γ : ZFSet.{u}} (hs : β ⊆ γ) (h : Test₃ T F W' x β) : Test₃ T F W' x γ :=
    fun v hv hx ↦
      let ⟨n, hn, A, hA, hw, hr⟩ := h v hv hx
      ⟨n, hn, A, hA, hWm' A β γ hs hw, hr⟩
  have hm₄ {x β γ : ZFSet.{u}} (hs : β ⊆ γ)
      (h : Test₄ T F (powersetIn (finalModel hG).carrier natPairs) W x β) :
      Test₄ T F (powersetIn (finalModel hG).carrier natPairs) W x γ := fun v hv hx hr ↦
    let ⟨t, ht, hw, h⟩ := h v hv hx hr
    ⟨t, ht, hWm t β γ hs hw, h⟩
  have hd₁ : Definable2 (finalModel hG).carrier fun _ α ↦ ∃ t ∈ T, W t α := by zfdef [hWd]
  have hd₂ : Definable2 (finalModel hG).carrier fun x α ↦ (∃ t ∈ T, W t α) ∧ Test₂ T W x α ∧
      Test₃ T F W' x α ∧ Test₄ T F (powersetIn (finalModel hG).carrier natPairs) W x α :=
    hd₁.and ((test₂_def hT hWd).and ((test₃_def hT hF hWd').and (test₄_def hT hF hP hWd)))
  obtain ⟨α, hα, hαR, hcb, ht⟩ := reflect_on hG hAll hR h3 h3c hd₂
    (fun x hx ↦ by
      obtain ⟨hxN, -⟩ := (mem_powersetIn (hfin h3)).mp hx
      obtain ⟨t, ht⟩ := h.nonempty
      obtain ⟨β₁, hβ₁, h1⟩ := hWe t ht (h.subset t ht)
      obtain ⟨⟨β₂, hβ₂, h2⟩, ⟨β₃, hβ₃, h3⟩, β₄, hβ₄, h4⟩ := exists_tests hT hF h
        ⟨_, aleph1In_mem_aleph2In⟩ (fun t ht ↦ hWe t ht (h.subset t ht))
        (fun A hA ↦ hWe' A hA (h.subset_omega A hA)) x hxN
      obtain ⟨γ, hγ, h1γ, h2γ⟩ := hmax β₁ β₂ hβ₁ hβ₂
      obtain ⟨δ, hδ, h3δ, h4δ⟩ := hmax β₃ β₄ hβ₃ hβ₄
      obtain ⟨ε, hε, hγε, hδε⟩ := hmax γ δ hγ hδ
      exact ⟨ε, hε, hm₁ (fun _ h ↦ hγε (h1γ h)) ⟨t, ht, h1⟩, hm₂ (fun _ h ↦ hγε (h2γ h)) h2,
        hm₃ (fun _ h ↦ hδε (h3δ h)) h3, hm₄ (fun _ h ↦ hδε (h4δ h)) h4⟩)
    fun x _ β γ hs ⟨h1, h2, h3, h4⟩ ↦ ⟨hm₁ hs h1, hm₂ hs h2, hm₃ hs h3, hm₄ hs h4⟩
  obtain ⟨hd, hs⟩ := hWs α hα
  obtain ⟨hd', hs'⟩ := hWs' α hα
  have hZ' := natPairs_mem (V := (stage hG hα).carrier)
  have hw' := omega_mem (M := (stage hG hα).carrier)
  have hmT (t : ZFSet.{u}) :
      t ∈ ZFSet.sep (W · α) (powersetIn (stage hG hα).carrier natPairs) ↔ t ∈ T ∧ W t α := by
    rw [ZFSet.mem_sep, mem_powersetIn hZ']
    exact ⟨fun ⟨⟨_, htZ⟩, hw⟩ ↦ ⟨(hs t htZ hw).1, hw⟩, fun ⟨ht, hw⟩ ↦
      ⟨⟨(hs t (h.subset t ht) hw).2, h.subset t ht⟩, hw⟩⟩
  have hmF (A : ZFSet.{u}) :
      A ∈ ZFSet.sep (W' · α) (powersetIn (stage hG hα).carrier ZFSet.omega) ↔
        A ∈ F ∧ W' A α := by
    rw [ZFSet.mem_sep, mem_powersetIn hw']
    exact ⟨fun ⟨⟨_, htZ⟩, hw⟩ ↦ ⟨(hs' A htZ hw).1, hw⟩, fun ⟨hA, hw⟩ ↦
      ⟨⟨(hs' A (h.subset_omega A hA) hw).2, h.subset_omega A hA⟩, hw⟩⟩
  have hT' := sep_mem_of_definable hd (powersetIn_mem hZ')
  have hF' := sep_mem_of_definable hd' (powersetIn_mem hw')
  have h3' : ZFSet.prod ZFSet.omega natPairs ∈ (stage hG hα).carrier := prod_mem hw' hZ'
  refine ⟨α, hα, hαR, hcb, _, hT', _, hF', fun t ht ↦ ((hmT t).mp ht).1,
    fun A hA ↦ ((hmF A).mp hA).1,
    isPointFamilyIn_of_tests (stage_subset hG hα) h hT' hF' hmT hmF
      (ht ∅ ((mem_powersetIn h3').mpr ⟨empty_mem _, ZFSet.empty_subset _⟩)).1
      fun x hx hxs ↦ (ht x ((mem_powersetIn h3').mpr ⟨hx, hxs⟩)).2⟩

/-- Every point family of the last model contains a point family of some stage of
uncountable cofinality. -/
theorem exists_isPointFamilyIn_stage (hAll : CHStages S)
    (hG : IsGeneric (full S) G) {T F : ZFSet.{u}} (hT : T ∈ (finalModel hG).carrier)
    (hF : F ∈ (finalModel hG).carrier) (h : IsPointFamilyIn (finalModel hG).carrier T F) :
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, CountablyBounded (finalModel hG).carrier α ∧
      ∃ T' ∈ (stage hG hα).carrier, ∃ F' ∈ (stage hG hα).carrier, T' ⊆ T ∧ F' ⊆ F ∧
        IsPointFamilyIn (stage hG hα).carrier T' F' :=
  let ⟨α, ha, _, h⟩ := exists_isPointFamilyIn_stage_on hAll hG TrivialGluing.reaching_aleph2 hT hF h
  ⟨α, ha, h⟩

/-- It suffices to free point families from stages of uncountable cofinality in a reaching set. -/
theorem ProperIteration.CHStages.pointFamiliesFreeIn_on (hAll : CHStages S)
    (hG : IsGeneric (full S) G) {R : ZFSet.{u}}
    (hR : TrivialGluing.Reaching (finalModel hG).carrier R)
    (h : ∀ α (hα : α ∈ aleph2In M.carrier), α ∈ R → CountablyBounded (finalModel hG).carrier α →
      ∀ T ∈ (stage hG hα).carrier, ∀ F ∈ (stage hG hα).carrier,
        IsPointFamilyIn (stage hG hα).carrier T F → ∃ D ∈ (finalModel hG).carrier,
          D ⊆ T ∧ ¬ IsCountableIn (finalModel hG).carrier D ∧ IsFreeIn D) :
    PointFamiliesFreeIn (finalModel hG).carrier := by
  intro T hT F hF hTF
  obtain ⟨α, hα, hαR, hcb, T', hT', F', hF', hs, -, h'⟩ :=
    exists_isPointFamilyIn_stage_on hAll hG hR hT hF hTF
  obtain ⟨D, hD, hDT, hc, hf⟩ := h α hα hαR hcb T' hT' F' hF' h'
  exact ⟨D, hD, fun _ h ↦ hs (hDT h), hc, hf⟩

/-- **Reflection.** Suppose that every point family of a stage of uncountable cofinality has an
uncountable free set of points in the last model. Then every point family of the last model has
one. -/
theorem ProperIteration.CHStages.pointFamiliesFreeIn (hAll : CHStages S)
    (hG : IsGeneric (full S) G)
    (h : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      ∀ T ∈ (stage hG hα).carrier, ∀ F ∈ (stage hG hα).carrier,
        IsPointFamilyIn (stage hG hα).carrier T F → ∃ D ∈ (finalModel hG).carrier,
          D ⊆ T ∧ ¬ IsCountableIn (finalModel hG).carrier D ∧ IsFreeIn D) :
    PointFamiliesFreeIn (finalModel hG).carrier :=
  hAll.pointFamiliesFreeIn_on hG TrivialGluing.reaching_aleph2 fun α hα _ ↦ h α hα

@[inherit_doc ProperIteration.CHStages.pointFamiliesFreeIn]
theorem ProperIteration.AllPic.pointFamiliesFreeIn (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (full S) G)
    (h : ∀ α (hα : α ∈ aleph2In M.carrier), CountablyBounded (finalModel hG).carrier α →
      ∀ T ∈ (stage hG hα).carrier, ∀ F ∈ (stage hG hα).carrier,
        IsPointFamilyIn (stage hG hα).carrier T F → ∃ D ∈ (finalModel hG).carrier,
          D ⊆ T ∧ ¬ IsCountableIn (finalModel hG).carrier D ∧ IsFreeIn D) :
    PointFamiliesFreeIn (finalModel hG).carrier :=
  (hAll.chStages hCH).pointFamiliesFreeIn hG h

end TopologyByExample.Forcing
