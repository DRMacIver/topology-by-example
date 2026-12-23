/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.RegularOpen
public import TopologyByExample.Forcing.CaptureTheta.PullName
public import TopologyByExample.Forcing.CaptureIteration.FanCode
public import TopologyByExample.Forcing.CaptureIteration.Formula

/-!
# Laver-fan successor steps with ground stems and complete embeddings

We build the ground-stem two-step forcing `fanProdPoset P U_name` for a
`P`-name `U_name` of an ultrafilter family `CaptureIteration.IsFamily`
(`notes/forcing/eight-models/extensions.md` lines 236–250, 281–300):

1. `nicePool P`: the internal set of nice `P`-names for subsets of
   `finSeqs ZFSet.omega`, with `fullTreeName`, `interTreeName`,
   `coneTreeName`, and `mapNiceName` (along any `CompleteEmbedding`).
2. `fanCondReq`, `fanSubReq`: uniform forcing requirements for Laver-tree
   validity (with prescribed ground stem `s`) and subtree inclusion.
3. `fanProdPoset P U_name hUn hfam`: conditions `(p, s, τ)` ordered by
   `P.Le q p ∧ s ⊆ t ∧ q ⊩ σ ⊆ τ`.
4. `fanProd_ccc`: `HasCCC M.carrier P → HasCCC M.carrier (fanProdPoset ...)`.
5. `fanProd_outer_countable`: every countable subset `D ⊆ X` (`X ∈ M[G]`)
   in a `fanProdPoset`-extension is covered by a countable `E ⊆ X` in `M[G]`
   (by stem compatibility via `interTreeName`).
6. `fanProd_complete_embed`: whenever `i : CompleteEmbedding P Q` and `U_Q`
   extends `U_P` on `P(ω)^{M[i.preimage G_Q]}`, the pullback map
   `(p, s, τ) ↦ (i p, s, mapNiceName i τ)` is a `CompleteEmbedding`, hence
   induces an exact forcing projection and Galois-adjoint embedding on
   `roPoset` via `CaptureTheta.RegularOpen`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureIteration CaptureFan

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {U_name p q r s t v σ τ : ZFSet.{u}}

/-! ### Nice `P`-names for subsets of `finSeqs ZFSet.omega` -/

/-- The internal set `{ check one t | t ∈ finSeqs ZFSet.omega }`. -/
def checkSeqs (one : ZFSet.{u}) : ZFSet.{u} :=
  dom (check one (finSeqs ZFSet.omega.{u}))

/-- `checkSeqs one` belongs to `M.carrier`. -/
theorem checkSeqs_mem {one : ZFSet.{u}} (ho : one ∈ M.carrier) :
    checkSeqs one ∈ M.carrier :=
  dom_mem (check_mem ho (finSeqs_mem_of_mem omega_mem))

/-- Membership in `checkSeqs one`. -/
theorem mem_checkSeqs {one x : ZFSet.{u}} :
    x ∈ checkSeqs one ↔ ∃ t ∈ finSeqs ZFSet.omega.{u}, x = check one t := by
  rw [checkSeqs, mem_dom]
  constructor
  · rintro ⟨y, hy⟩
    obtain ⟨t, ht, hpair⟩ := (mem_check.mp hy)
    exact ⟨t, ht, (ZFSet.pair_inj.mp hpair).1⟩
  · rintro ⟨t, ht, rfl⟩
    exact ⟨one, mem_check.mpr ⟨t, ht, rfl⟩⟩

/-- The internal pool of nice `P`-names for subsets of `finSeqs ZFSet.omega`. -/
def nicePool (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  powersetIn M.carrier (ZFSet.prod (checkSeqs P.one) P.P)

/-- `nicePool P` belongs to `M.carrier`. -/
theorem nicePool_mem (P : ForcingPoset M.carrier) : nicePool P ∈ M.carrier :=
  powersetIn_mem (prod_mem (checkSeqs_mem P.one_mem) P.P_mem)

/-- Every element of `nicePool P` belongs to `M.carrier` and is a `P`-name. -/
theorem name_of_mem_nicePool (hτ : τ ∈ nicePool P) : Name P τ := by
  obtain ⟨hτm, hτsub⟩ := (mem_powersetIn (prod_mem (checkSeqs_mem P.one_mem) P.P_mem)).mp hτ
  refine ⟨hτm, isName_iff.mpr fun z hz ↦ ?_⟩
  obtain ⟨x, hx, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hτsub hz)
  obtain ⟨t, -, rfl⟩ := mem_checkSeqs.mp hx
  exact ⟨check P.one t, p, rfl, hp, isName_check P.one_mem_P t⟩

/-- Evaluation of a nice name `τ ∈ nicePool P`. -/
theorem mem_val_nicePool (hG : IsGeneric P G) (hτ : τ ∈ nicePool P) {t : ZFSet.{u}} :
    t ∈ val G τ ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ ∃ p ∈ G, ZFSet.pair (check P.one t) p ∈ τ := by
  have hsub := ((mem_powersetIn (prod_mem (checkSeqs_mem P.one_mem) P.P_mem)).mp hτ).2
  rw [mem_val]
  constructor
  · rintro ⟨σ, p, hpair, hpG, rfl⟩
    obtain ⟨x, hx, _, _, heq'⟩ := ZFSet.mem_prod.mp (hsub hpair)
    obtain ⟨t', ht', rfl⟩ := mem_checkSeqs.mp hx
    have hσeq : σ = check P.one t' := (ZFSet.pair_inj.mp heq').1
    subst hσeq
    rw [val_check hG.one_mem t']
    exact ⟨ht', p, hpG, hpair⟩
  · rintro ⟨-, p, hpG, hpair⟩
    exact ⟨check P.one t, p, hpair, hpG, val_check hG.one_mem t⟩

/-- Every nice name evaluates to a subset of `finSeqs ZFSet.omega`. -/
theorem val_nicePool_sub (hG : IsGeneric P G) (hτ : τ ∈ nicePool P) :
    val G τ ⊆ finSeqs ZFSet.omega.{u} :=
  fun _ ht ↦ ((mem_val_nicePool hG hτ).mp ht).1

/-- Full tree nice name evaluating to `finSeqs ZFSet.omega`. -/
def fullTreeName (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  check P.one (finSeqs ZFSet.omega.{u})

/-- `fullTreeName P` belongs to `nicePool P`. -/
theorem fullTreeName_mem (P : ForcingPoset M.carrier) : fullTreeName P ∈ nicePool P := by
  refine (mem_powersetIn (prod_mem (checkSeqs_mem P.one_mem) P.P_mem)).mpr
    ⟨check_mem P.one_mem (finSeqs_mem_of_mem omega_mem), fun z hz ↦ ?_⟩
  obtain ⟨t, ht, rfl⟩ := mem_check.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t, ht, rfl⟩, P.one_mem_P⟩

/-- `fullTreeName P` evaluates to `finSeqs ZFSet.omega`. -/
theorem val_fullTreeName (hG : IsGeneric P G) :
    val G (fullTreeName P) = finSeqs ZFSet.omega.{u} :=
  val_check hG.one_mem (finSeqs ZFSet.omega.{u})

/-- Nice-name intersection of two nice names `τ₁, τ₂ ∈ nicePool P`. -/
def interTreeName (P : ForcingPoset M.carrier) (τ₁ τ₂ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ x ∈ checkSeqs P.one, ∃ r ∈ P.P, z = ZFSet.pair x r ∧
    ∃ p₁ ∈ P.P, ∃ p₂ ∈ P.P,
      ZFSet.pair x p₁ ∈ τ₁ ∧ ZFSet.pair x p₂ ∈ τ₂ ∧ P.Le r p₁ ∧ P.Le r p₂)
    (ZFSet.prod (checkSeqs P.one) P.P)

/-- `interTreeName P τ₁ τ₂` belongs to `nicePool P`. -/
theorem interTreeName_mem {τ₁ τ₂ : ZFSet.{u}} (h₁ : τ₁ ∈ M.carrier) (h₂ : τ₂ ∈ M.carrier) :
    interTreeName P τ₁ τ₂ ∈ nicePool P := by
  have hcm := checkSeqs_mem P.one_mem
  have hPm := P.P_mem
  have hlm := P.le_mem
  have hm : interTreeName P τ₁ τ₂ ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) (prod_mem hcm hPm)
  exact (mem_powersetIn (prod_mem hcm hPm)).mpr ⟨hm, ZFSet.sep_subset⟩

/-- `interTreeName` evaluates to the intersection of the two evaluations. -/
theorem val_interTreeName {τ₁ τ₂ : ZFSet.{u}} (hG : IsGeneric P G)
    (h₁ : τ₁ ∈ nicePool P) (h₂ : τ₂ ∈ nicePool P) :
    val G (interTreeName P τ₁ τ₂) = val G τ₁ ∩ val G τ₂ := by
  have h₁m := (name_of_mem_nicePool h₁).mem
  have h₂m := (name_of_mem_nicePool h₂).mem
  ext t
  rw [mem_val_nicePool hG (interTreeName_mem h₁m h₂m), ZFSet.mem_inter,
    mem_val_nicePool hG h₁, mem_val_nicePool hG h₂]
  constructor
  · rintro ⟨ht, r, hrG, hpair⟩
    obtain ⟨-, x, _, r', _, hpeq, p₁, hp₁, p₂, hp₂, hxp₁, hxp₂, hrp₁, hrp₂⟩ :=
      ZFSet.mem_sep.mp hpair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    exact ⟨⟨ht, p₁, hG.upward hrG hp₁ hrp₁, hxp₁⟩, ⟨ht, p₂, hG.upward hrG hp₂ hrp₂, hxp₂⟩⟩
  · rintro ⟨⟨ht, p₁, hp₁G, hxp₁⟩, ⟨-, p₂, hp₂G, hxp₂⟩⟩
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.directed hp₁G hp₂G
    refine ⟨ht, r, hrG, ZFSet.mem_sep.mpr ⟨?_, check P.one t,
      mem_checkSeqs.mpr ⟨t, ht, rfl⟩, r, hG.subset hrG, rfl,
      p₁, hG.subset hp₁G, p₂, hG.subset hp₂G, hxp₁, hxp₂, hrp₁, hrp₂⟩⟩
    exact ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t, ht, rfl⟩, hG.subset hrG⟩

/-- Nice name for the Laver subtree `laverSubtree (val G τ) t`. -/
def coneTreeName (P : ForcingPoset M.carrier) (τ t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ v ∈ finSeqs ZFSet.omega.{u}, ∃ p ∈ P.P,
    z = ZFSet.pair (check P.one v) p ∧ (v ⊆ t ∨ t ⊆ v) ∧ ZFSet.pair (check P.one v) p ∈ τ)
    (ZFSet.prod (checkSeqs P.one) P.P)

/-- `coneTreeName P τ t` belongs to `nicePool P`. -/
theorem coneTreeName_mem (hτ : τ ∈ M.carrier) (ht : t ∈ M.carrier) :
    coneTreeName P τ t ∈ nicePool P := by
  have hcm := checkSeqs_mem P.one_mem
  have hPm := P.P_mem
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have ho : P.one ∈ M.carrier := P.one_mem
  have hchk := definable2_check (M := M.carrier) ho
  have hdef : Definable1 M.carrier fun z ↦
      ∃ v ∈ finSeqs ZFSet.omega.{u}, ∃ p ∈ P.P, ∃ x ∈ checkSeqs P.one,
        x = check P.one v ∧ z = ZFSet.pair x p ∧ (v ⊆ t ∨ t ⊆ v) ∧ ZFSet.pair x p ∈ τ := by
    zfdef [hchk]
  have heq : coneTreeName P τ t = ZFSet.sep (fun z ↦
      ∃ v ∈ finSeqs ZFSet.omega.{u}, ∃ p ∈ P.P, ∃ x ∈ checkSeqs P.one,
        x = check P.one v ∧ z = ZFSet.pair x p ∧ (v ⊆ t ∨ t ⊆ v) ∧ ZFSet.pair x p ∈ τ)
      (ZFSet.prod (checkSeqs P.one) P.P) := by
    ext z; simp only [coneTreeName, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun v ↦ and_congr_right fun hv ↦
      exists_congr fun p ↦ and_congr_right fun _ ↦
        ⟨fun ⟨hz, h1, h2⟩ ↦ ⟨check P.one v, mem_checkSeqs.mpr ⟨v, hv, rfl⟩, rfl, hz, h1, h2⟩,
          fun ⟨_, _, rfl, hz, h1, h2⟩ ↦ ⟨hz, h1, h2⟩⟩
  have hm : coneTreeName P τ t ∈ M.carrier := by
    rw [heq]; exact sep_mem_of_definable hdef (prod_mem hcm hPm)
  exact (mem_powersetIn (prod_mem hcm hPm)).mpr ⟨hm, ZFSet.sep_subset⟩

/-- `coneTreeName` evaluates to `laverSubtree (val G τ) t`. -/
theorem val_coneTreeName (hG : IsGeneric P G) (hτ : τ ∈ nicePool P) (ht : t ∈ M.carrier) :
    val G (coneTreeName P τ t) = laverSubtree (val G τ) t := by
  have hτm := (name_of_mem_nicePool hτ).mem
  ext v
  rw [mem_val_nicePool hG (coneTreeName_mem hτm ht), laverSubtree, ZFSet.mem_sep,
    mem_val_nicePool hG hτ]
  constructor
  · rintro ⟨hv, p, hpG, hpair⟩
    obtain ⟨-, v', _, p', _, hpeq, hcomp, hvp⟩ := ZFSet.mem_sep.mp hpair
    obtain ⟨hce, rfl⟩ := ZFSet.pair_inj.mp hpeq
    have hve : v = v' := by
      have h1 := val_check hG.one_mem v
      have h2 := val_check hG.one_mem v'
      rw [hce] at h1; exact h1.symm.trans h2
    subst hve
    exact ⟨⟨hv, p, hpG, hvp⟩, hcomp⟩
  · rintro ⟨⟨hv, p, hpG, hvp⟩, hcomp⟩
    exact ⟨hv, p, hpG, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨v, hv, rfl⟩, hG.subset hpG⟩,
        v, hv, p, hG.subset hpG, rfl, hcomp, hvp⟩⟩

/-- Push a nice `P`-name forward along a `CompleteEmbedding i : P → Q`. -/
def mapNiceName (i : CompleteEmbedding P Q) (τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ Q.P,
    z = ZFSet.pair (check Q.one t) q ∧
      ∃ p ∈ P.P, ZFSet.pair (check P.one t) p ∈ τ ∧ ZFSet.pair p q ∈ i.fn)
    (ZFSet.prod (checkSeqs Q.one) Q.P)

/-- `mapNiceName i τ` belongs to `nicePool Q`. -/
theorem mapNiceName_mem (i : CompleteEmbedding P Q) (hτ : τ ∈ M.carrier) :
    mapNiceName i τ ∈ nicePool Q := by
  have hcQm := checkSeqs_mem Q.one_mem
  have hcPm := checkSeqs_mem P.one_mem
  have hQm := Q.P_mem
  have hPm := P.P_mem
  have him := i.fn_mem
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hcP := definable2_check (M := M.carrier) P.one_mem
  have hcQ := definable2_check (M := M.carrier) Q.one_mem
  have hdef : Definable1 M.carrier fun z ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ Q.P, ∃ xQ ∈ checkSeqs Q.one,
        xQ = check Q.one t ∧ z = ZFSet.pair xQ q ∧
        ∃ p ∈ P.P, ∃ xP ∈ checkSeqs P.one,
          xP = check P.one t ∧ ZFSet.pair xP p ∈ τ ∧ ZFSet.pair p q ∈ i.fn := by
    zfdef [hcP, hcQ]
  have heq : mapNiceName i τ = ZFSet.sep (fun z ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ q ∈ Q.P, ∃ xQ ∈ checkSeqs Q.one,
        xQ = check Q.one t ∧ z = ZFSet.pair xQ q ∧
        ∃ p ∈ P.P, ∃ xP ∈ checkSeqs P.one,
          xP = check P.one t ∧ ZFSet.pair xP p ∈ τ ∧ ZFSet.pair p q ∈ i.fn)
      (ZFSet.prod (checkSeqs Q.one) Q.P) := by
    ext z; simp only [mapNiceName, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun ht ↦
      exists_congr fun q ↦ and_congr_right fun _ ↦
        ⟨fun ⟨hz, p, hp, htp, hpq⟩ ↦
            ⟨check Q.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, hz,
              p, hp, check P.one t, mem_checkSeqs.mpr ⟨t, ht, rfl⟩, rfl, htp, hpq⟩,
          fun ⟨_, _, rfl, hz, p, hp, _, _, rfl, htp, hpq⟩ ↦ ⟨hz, p, hp, htp, hpq⟩⟩
  have hm : mapNiceName i τ ∈ M.carrier := by
    rw [heq]; exact sep_mem_of_definable hdef (prod_mem hcQm hQm)
  exact (mem_powersetIn (prod_mem hcQm hQm)).mpr ⟨hm, ZFSet.sep_subset⟩

/-- `mapNiceName i τ` evaluates in `G_Q` to `val (i.preimage G_Q) τ`. -/
theorem val_mapNiceName (i : CompleteEmbedding P Q) (hG : IsGeneric Q G)
    (hτ : τ ∈ nicePool P) :
    val G (mapNiceName i τ) = val (i.preimage G) τ := by
  have hτm := (name_of_mem_nicePool hτ).mem
  have hGp : IsGeneric P (i.preimage G) := i.preimage_isGeneric hG
  have hfun := isFunction_of_isFunc i.isFunc
  ext t
  rw [mem_val_nicePool hG (mapNiceName_mem i hτm), mem_val_nicePool hGp hτ]
  constructor
  · rintro ⟨ht, q, hqG, hpair⟩
    obtain ⟨-, t', _, q', _, hpeq, p, hpP, htp, hpq⟩ := ZFSet.mem_sep.mp hpair
    obtain ⟨hce, rfl⟩ := ZFSet.pair_inj.mp hpeq
    have hte : t = t' := by
      have h1 := val_check hG.one_mem t
      have h2 := val_check hG.one_mem t'
      rw [hce] at h1; exact h1.symm.trans h2
    subst hte
    have hq_eq : apply i.fn p = q := apply_eq_of_mem hfun hpq
    exact ⟨ht, p, ⟨hpP, hq_eq.symm ▸ hqG⟩, htp⟩
  · rintro ⟨ht, p, ⟨hpP, hipG⟩, htp⟩
    have hgraph : ZFSet.pair p (apply i.fn p) ∈ i.fn :=
      pair_apply_mem hfun ((dom_eq_of_isFunc i.isFunc).symm ▸ hpP)
    exact ⟨ht, apply i.fn p, hipG, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checkSeqs.mpr ⟨t, ht, rfl⟩, i.apply_mem_P hpP⟩,
        t, ht, apply i.fn p, i.apply_mem_P hpP, rfl, p, hpP, htp, hgraph⟩⟩

/-! ### Uniform requirements for Laver trees over an ultrafilter family -/

/-- Uniform requirement: `T` is a Laver tree in `familySystem U` with stem `s`. -/
def fanCondReq : Requirement.{u} where
  test V _ U s _ T :=
    IsFamily V U ∧ s ∈ T ∧
    (∀ t ∈ T, ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n ZFSet.omega.{u} t) ∧
    (∀ t ∈ T, ∀ m ∈ dom t, ∃ t' ∈ T, ∀ z ∈ V,
      z ∈ t' ↔ z ∈ t ∧ ∃ a ∈ m, ∃ b ∈ ZFSet.omega.{u}, z = ZFSet.pair a b) ∧
    (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
    ∀ t ∈ T, s ⊆ t →
      ∀ A ∈ V, (∀ k ∈ V, k ∈ A ↔ k ∈ ZFSet.omega.{u} ∧
        ∃ t' ∈ T, ∀ z ∈ V, z ∈ t' ↔ z ∈ t ∨ z = ZFSet.pair (dom t) k) →
      A ∈ fanAt U t
  uniform := by
    have hfam := CaptureIteration.family_uniform.{u}
    have ht2 := CaptureIteration.fan_term (x := fun _ _ ρ ↦ ρ 3) (y := fun _ _ ρ ↦ ρ 2)
      (.var 3) (.var 2)
    have h : TreePoset.Uniform.{u} fun V _ ρ ↦
        IsFamily V (ρ 0) ∧ ρ 1 ∈ ρ 3 ∧
        (∀ t ∈ ρ 3, ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n ZFSet.omega.{u} t) ∧
        (∀ t ∈ ρ 3, ∀ m ∈ dom t, ∃ t' ∈ ρ 3, ∀ z ∈ V,
          z ∈ t' ↔ z ∈ t ∧ ∃ a ∈ m, ∃ b ∈ ZFSet.omega.{u}, z = ZFSet.pair a b) ∧
        (∀ t ∈ ρ 3, t ⊆ ρ 1 ∨ ρ 1 ⊆ t) ∧
        ∀ t ∈ ρ 3, ρ 1 ⊆ t →
          ∀ A ∈ V, (∀ k ∈ V, k ∈ A ↔ k ∈ ZFSet.omega.{u} ∧
            ∃ t' ∈ ρ 3, ∀ z ∈ V, z ∈ t' ↔ z ∈ t ∨ z = ZFSet.pair (dom t) k) →
          ∃ B ∈ V, B = fanAt (ρ 0) t ∧ A ∈ B := by
      uform [hfam, ht2, CaptureFormula.Term.domain]
    exact h.of_iff fun V _ ρ hρ ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun t ht ↦ imp_congr_right fun _ ↦
      forall₂_congr fun A _ ↦ imp_congr_right fun _ ↦
        ⟨fun ⟨_, _, heq, hA⟩ ↦ heq ▸ hA,
          fun hA ↦ ⟨fanAt (ρ 0) t, fanAt_mem (hρ 0) (trans (hρ 3) ht), rfl, hA⟩⟩

/-- `fanCondReq.test` characterizes membership in `(familySystem U).poset` with stem `s`. -/
theorem fanCondReq_iff {V : Set ZFSet.{u}} [TransitiveModel V] {U s T : ZFSet.{u}}
    (hU : U ∈ V) (hT : T ∈ V) :
    fanCondReq.test V U s ∅ T ↔
      ∃ hfam : IsFamily V U,
        T ∈ (familySystem hU hfam).poset.P ∧ (familySystem hU hfam).Stem T s := by
  constructor
  · rintro ⟨hfam, hsT, hsub', hpref', hcomp, hlab⟩
    have hsub : T ⊆ finSeqs ZFSet.omega.{u} := fun t ht ↦ mem_finSeqs.mpr (hsub' t ht)
    have hpref : ∀ t ∈ T, ∀ m ∈ dom t, restrict t m ∈ T := by
      intro t htT m hm
      obtain ⟨t', ht'T, ht'⟩ := hpref' t htT m hm
      have htf : ZFSet.IsFunc (dom t) ZFSet.omega.{u} t := by
        obtain ⟨n, -, hn⟩ := mem_finSeqs.mp (hsub htT)
        rwa [dom_eq_of_isFunc hn]
      have heq : t' = restrict t m := ZFSet.ext fun z ↦ by
        by_cases hzV : z ∈ V
        · refine (ht' z hzV).trans ?_
          rw [mem_restrict]
          exact ⟨fun ⟨hzt, a, ham, b, _, hze⟩ ↦ ⟨hzt, a, ham, b, hze⟩,
            fun ⟨hzt, a, ham, b, hze⟩ ↦ ⟨hzt, a, ham, b,
              (ZFSet.pair_mem_prod.mp (htf.1 (hze ▸ hzt))).2, hze⟩⟩
        · constructor
          · intro hzt'; exact (hzV (trans (trans hT ht'T) hzt')).elim
          · intro hzr; exact (hzV (trans (trans hT htT) (mem_restrict.mp hzr).1)).elim
      exact heq ▸ ht'T
    have hstem : (familySystem hU hfam).Stem T s := by
      refine ⟨hsT, hcomp, fun t htT hst ↦ ?_⟩
      have htV : t ∈ V := trans hT htT
      refine hlab t htT hst (CreatureQSet.lab T t)
        (CreatureQSet.lab_mem hT htV) fun k hkV ↦ ?_
      change k ∈ ZFSet.sep (fun k ↦ snoc t k ∈ T) ZFSet.omega ↔ _
      rw [ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ ⟨fun hstT ↦ ⟨snoc t k, hstT, fun z _ ↦ ?_⟩, ?_⟩
      · exact mem_snoc.trans or_comm
      · rintro ⟨t', ht'T, ht'⟩
        have heq : t' = snoc t k := ZFSet.ext fun z ↦ by
          by_cases hzV : z ∈ V
          · exact (ht' z hzV).trans (or_comm.trans mem_snoc.symm)
          · constructor
            · intro hzt'; exact (hzV (trans (trans hT ht'T) hzt')).elim
            · intro hzs
              rcases mem_snoc.mp hzs with hze | hzt
              · exact (hzV (hze ▸ pair_mem (dom_mem htV) hkV)).elim
              · exact (hzV (trans htV hzt)).elim
        exact heq ▸ ht'T
    exact ⟨hfam, (familySystem hU hfam).mem_poset.mpr
      ⟨⟨hT, hsub, hpref, s, hstem.laver hsub⟩, s, hstem⟩, hstem⟩
  · rintro ⟨hfam, hTP, hstem⟩
    have hl := ((familySystem hU hfam).mem_poset.mp hTP).1
    refine ⟨hfam, hstem.1, fun t ht ↦ mem_finSeqs.mp (hl.2.1 ht), ?_, hstem.2.1,
      fun t htT hst A hAV hA ↦ ?_⟩
    · intro t htT m hm
      obtain ⟨n, -, hn⟩ := mem_finSeqs.mp (hl.2.1 htT)
      refine ⟨restrict t m, hl.2.2.1 t htT m hm, fun z _ ↦ ?_⟩
      rw [mem_restrict]
      exact ⟨fun ⟨hzt, a, ham, b, hze⟩ ↦ ⟨hzt, a, ham, b,
          (ZFSet.pair_mem_prod.mp (hn.1 (hze ▸ hzt))).2, hze⟩,
        fun ⟨hzt, a, ham, b, _, hze⟩ ↦ ⟨hzt, a, ham, b, hze⟩⟩
    · have htV : t ∈ V := trans hT htT
      have heq : A = CreatureQSet.lab T t := ZFSet.ext fun k ↦ by
        by_cases hkV : k ∈ V
        · refine (hA k hkV).trans ?_
          change (_ ∧ _) ↔ k ∈ ZFSet.sep (fun k ↦ snoc t k ∈ T) ZFSet.omega
          rw [ZFSet.mem_sep]
          refine and_congr_right fun _ ↦ ⟨?_, fun hstT ↦ ⟨snoc t k, hstT, fun z _ ↦ ?_⟩⟩
          · rintro ⟨t', ht'T, ht'⟩
            have hteq : t' = snoc t k := ZFSet.ext fun z ↦ by
              by_cases hzV : z ∈ V
              · exact (ht' z hzV).trans (or_comm.trans mem_snoc.symm)
              · constructor
                · intro hzt'; exact (hzV (trans (trans hT ht'T) hzt')).elim
                · intro hzs
                  rcases mem_snoc.mp hzs with hze | hzt
                  · exact (hzV (hze ▸ pair_mem (dom_mem htV) hkV)).elim
                  · exact (hzV (trans htV hzt)).elim
            exact hteq ▸ ht'T
          · exact mem_snoc.trans or_comm
        · constructor
          · intro hkA; exact (hkV (trans hAV hkA)).elim
          · intro hkL; exact (hkV (trans omega_mem (ZFSet.mem_sep.mp hkL).1)).elim
      rw [heq]
      exact hstem.2.2 t htT hst

/-- Uniform requirement: `S ⊆ T`. -/
def fanSubReq : Requirement.{u} where
  test _ _ S T _ _ := S ⊆ T
  uniform := by uform

/-! ### Ground-stem two-step forcing `fanProdPoset` -/

/-- The raw carrier of `fanProdPoset P U_name`: triples `(p, s, τ)`. -/
def fanRaw (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  ZFSet.prod P.P (ZFSet.prod (finSeqs ZFSet.omega.{u}) (nicePool P))

/-- `fanRaw P` belongs to `M.carrier`. -/
theorem fanRaw_mem (P : ForcingPoset M.carrier) : fanRaw P ∈ M.carrier :=
  prod_mem P.P_mem (prod_mem (finSeqs_mem_of_mem omega_mem) (nicePool_mem P))

/-- Carrier of `fanProdPoset P U_name`. -/
def fanCarrier (P : ForcingPoset M.carrier) (U_name : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
    c = ZFSet.pair p (ZFSet.pair s τ) ∧
    fanCondReq.Forced M.carrier P.P P.le p U_name (check P.one s) (check P.one ∅) τ)
    (fanRaw P)

/-- Membership in `fanCarrier`. -/
theorem mem_fanCarrier {c : ZFSet.{u}} :
    c ∈ fanCarrier P U_name ↔
      ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
        c = ZFSet.pair p (ZFSet.pair s τ) ∧
        fanCondReq.Forced M.carrier P.P P.le p U_name (check P.one s) (check P.one ∅) τ := by
  rw [fanCarrier, ZFSet.mem_sep]
  refine ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨p, hp, s, hs, τ, hτ, rfl, -⟩ := h
  exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hs, hτ⟩⟩

/-- Helper: forcing `fanCondReq` on a valid condition translates directly to
truth in every generic extension containing `p`. -/
theorem fanCond_of_forced {hUn : Name P U_name}
    {hs : s ∈ finSeqs ZFSet.omega.{u}} {hτ : τ ∈ nicePool P}
    (hf : fanCondReq.Forced M.carrier P.P P.le p U_name (check P.one s) (check P.one ∅) τ)
    (hG : IsGeneric P G) (hpG : p ∈ G) :
    ∃ hfam : IsFamily (M.extend P hG).carrier (val G U_name),
      val G τ ∈ (familySystem (hUn.value hG) hfam).poset.P ∧
      (familySystem (hUn.value hG) hfam).Stem (val G τ) s := by
  have hsN : Name P (check P.one s) :=
    ⟨check_mem P.one_mem (trans (finSeqs_mem_of_mem omega_mem) hs), isName_check P.one_mem_P s⟩
  have heN : Name P (check P.one ∅) :=
    ⟨check_mem P.one_mem (empty_mem M.carrier), isName_check P.one_mem_P ∅⟩
  have ht := (fanCondReq.truth hUn hsN heN (name_of_mem_nicePool hτ) hG).mpr ⟨p, hpG, hf⟩
  rw [val_check hG.one_mem s, val_check hG.one_mem ∅] at ht
  exact (fanCondReq_iff (hUn.value hG) ((name_of_mem_nicePool hτ).value hG)).mp ht

/-- Helper: truth of `fanCondReq` in all `P`-generics containing `p` implies forcing. -/
theorem forced_fanCond {hUn : Name P U_name} {hp : p ∈ P.P}
    {hs : s ∈ finSeqs ZFSet.omega.{u}} {hτ : τ ∈ nicePool P}
    (hall : ∀ G, ∀ hG : IsGeneric P G, p ∈ G →
      ∃ hfam : IsFamily (M.extend P hG).carrier (val G U_name),
        val G τ ∈ (familySystem (hUn.value hG) hfam).poset.P ∧
        (familySystem (hUn.value hG) hfam).Stem (val G τ) s) :
    fanCondReq.Forced M.carrier P.P P.le p U_name (check P.one s) (check P.one ∅) τ := by
  have hsN : Name P (check P.one s) :=
    ⟨check_mem P.one_mem (trans (finSeqs_mem_of_mem omega_mem) hs), isName_check P.one_mem_P s⟩
  have heN : Name P (check P.one ∅) :=
    ⟨check_mem P.one_mem (empty_mem M.carrier), isName_check P.one_mem_P ∅⟩
  refine (fanCondReq.forced_iff hUn hsN heN (name_of_mem_nicePool hτ) hp).mpr fun G hG hpG ↦ ?_
  rw [val_check hG.one_mem s, val_check hG.one_mem ∅]
  exact (fanCondReq_iff (hUn.value hG) ((name_of_mem_nicePool hτ).value hG)).mpr (hall G hG hpG)

/-- Helper: `fanSubReq.Forced` iff `val G σ ⊆ val G τ` in every `P`-generic containing `q`. -/
theorem forced_fanSub_iff {hq : q ∈ P.P} {hσ : σ ∈ nicePool P} {hτ : τ ∈ nicePool P} :
    fanSubReq.Forced M.carrier P.P P.le q σ τ (check P.one ∅) (check P.one ∅) ↔
      ∀ G, IsGeneric P G → q ∈ G → val G σ ⊆ val G τ := by
  have heN : Name P (check P.one ∅) :=
    ⟨check_mem P.one_mem (empty_mem M.carrier), isName_check P.one_mem_P ∅⟩
  exact fanSubReq.forced_iff (name_of_mem_nicePool hσ) (name_of_mem_nicePool hτ) heN heN hq

/-- Ordering relation of `fanProdPoset P U_name`. -/
def fanLe (P : ForcingPoset M.carrier) (U_name c₁ c₂ : ZFSet.{u}) : Prop :=
  c₁ ∈ fanCarrier P U_name ∧ c₂ ∈ fanCarrier P U_name ∧
  ∃ q ∈ P.P, ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ σ ∈ nicePool P,
  ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
    c₁ = ZFSet.pair q (ZFSet.pair t σ) ∧ c₂ = ZFSet.pair p (ZFSet.pair s τ) ∧
    P.Le q p ∧ s ⊆ t ∧
    fanSubReq.Forced M.carrier P.P P.le q σ τ (check P.one ∅) (check P.one ∅)

/-- `fanCarrier P U_name` belongs to `M.carrier`. -/
theorem fanCarrier_mem (P : ForcingPoset M.carrier) (hUm : U_name ∈ M.carrier) :
    fanCarrier P U_name ∈ M.carrier := by
  have hPm := P.P_mem
  have hlm := P.le_mem
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hnp := nicePool_mem P
  have hcs := checkSeqs_mem P.one_mem
  have ho : P.one ∈ M.carrier := P.one_mem
  have he : check P.one ∅ ∈ M.carrier := check_mem ho (empty_mem M.carrier)
  have hchk := definable2_check (M := M.carrier) ho
  have hfc := fanCondReq.forced_term (V := M.carrier)
    (P := fun _ ↦ P.P) (l := fun _ ↦ P.le) (p := fun ρ ↦ ρ 3)
    (a := fun _ ↦ U_name) (b := fun ρ ↦ ρ 0) (c := fun _ ↦ check P.one ∅) (d := fun ρ ↦ ρ 1)
    (.const hPm) (.const hlm) (.var 3) (.const hUm) (.var 0) (.const he) (.var 1)
  have hdef : Definable1 M.carrier fun c ↦
      ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
        ∃ x ∈ checkSeqs P.one, x = check P.one s ∧
        c = ZFSet.pair p (ZFSet.pair s τ) ∧
        fanCondReq.Forced M.carrier P.P P.le p U_name x (check P.one ∅) τ := by
    zfdef [hchk, hfc]
  have heq : fanCarrier P U_name = ZFSet.sep (fun c ↦
      ∃ p ∈ P.P, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ nicePool P,
        ∃ x ∈ checkSeqs P.one, x = check P.one s ∧
        c = ZFSet.pair p (ZFSet.pair s τ) ∧
        fanCondReq.Forced M.carrier P.P P.le p U_name x (check P.one ∅) τ) (fanRaw P) := by
    ext c; simp only [fanCarrier, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun p ↦ and_congr_right fun _ ↦
      exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun τ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨hc, hf⟩ ↦ ⟨check P.one s, mem_checkSeqs.mpr ⟨s, hs, rfl⟩, rfl, hc, hf⟩,
          fun ⟨_, _, rfl, hc, hf⟩ ↦ ⟨hc, hf⟩⟩
  rw [heq]
  exact sep_mem_of_definable hdef (fanRaw_mem P)

/-- The ground-stem two-step Laver-fan forcing `P * L(U_name)`. -/
def fanProdPoset (P : ForcingPoset M.carrier) (U_name : ZFSet.{u})
    (hUn : Name P U_name)
    (hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name)) :
    ForcingPoset M.carrier where
  P := fanCarrier P U_name
  le := ZFSet.pairSep (fanLe P U_name) (fanCarrier P U_name) (fanCarrier P U_name)
  one := ZFSet.pair P.one (ZFSet.pair ∅ (fullTreeName P))
  P_mem := fanCarrier_mem P hUn.mem
  le_mem := by
    have hcm := fanCarrier_mem P hUn.mem
    have hPm := P.P_mem
    have hlm := P.le_mem
    have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
    have hnp := nicePool_mem P
    have he : check P.one ∅ ∈ M.carrier := check_mem P.one_mem (empty_mem M.carrier)
    have hfs := fanSubReq.forced_term (V := M.carrier)
      (P := fun _ ↦ P.P) (l := fun _ ↦ P.le) (p := fun ρ ↦ ρ 5)
      (a := fun ρ ↦ ρ 3) (b := fun ρ ↦ ρ 0)
      (c := fun _ ↦ check P.one ∅) (d := fun _ ↦ check P.one ∅)
      (.const hPm) (.const hlm) (.var 5) (.var 3) (.var 0) (.const he) (.const he)
    exact pairSep_mem (by unfold fanLe; zfdef [CapturePatterns.le_def P, hfs]) hcm hcm
  one_mem := pair_mem P.one_mem
    (pair_mem (empty_mem _) (name_of_mem_nicePool (fullTreeName_mem P)).mem)
  one_mem_P := mem_fanCarrier.mpr ⟨P.one, P.one_mem_P, ∅, empty_mem_finSeqs_omega,
    fullTreeName P, fullTreeName_mem P, rfl,
    forced_fanCond (hUn := hUn) (hp := P.one_mem_P) (hs := empty_mem_finSeqs_omega)
      (hτ := fullTreeName_mem P) fun G hG _ ↦ by
        refine ⟨hfam G hG, ?_, ?_⟩
        · rw [val_fullTreeName hG]; exact (familySystem (hUn.value hG) (hfam G hG)).poset.one_mem_P
        · rw [val_fullTreeName hG]; exact (familySystem (hUn.value hG) (hfam G hG)).stem_full⟩
  le_subset := Filling.pairSep_subset
  le_refl := fun c hc ↦ by
    obtain ⟨p, hp, s, hs, τ, hτ, rfl, hf⟩ := mem_fanCarrier.mp hc
    exact Filling.pair_mem_pairSep.mpr ⟨hc, hc, hc, hc,
      p, hp, s, hs, τ, hτ, p, hp, s, hs, τ, hτ, rfl, rfl, P.le_refl p hp, fun _ h ↦ h,
      forced_fanSub_iff (hq := hp) (hσ := hτ) (hτ := hτ) |>.mpr fun _ _ _ _ h ↦ h⟩
  le_trans := fun c₁ c₂ c₃ h₁ h₂ ↦ by
    obtain ⟨hc₁, hc₂, q, hq, t, ht, σ, hσ, p, hp, s, hs, τ, hτ, he₁, he₂, hqp, hst, hf₁⟩ :=
      (Filling.pair_mem_pairSep.mp h₁).2.2
    obtain ⟨-, hc₃, p', hp', s', hs', τ', hτ', r, hr, u, hu, ρ, hρ, he₂', he₃, hp'r, hus', hf₂⟩ :=
      (Filling.pair_mem_pairSep.mp h₂).2.2
    have hpeq := he₂.symm.trans he₂'
    obtain ⟨rfl, hrest⟩ := ZFSet.pair_inj.mp hpeq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hrest
    refine Filling.pair_mem_pairSep.mpr ⟨hc₁, hc₃, hc₁, hc₃,
      q, hq, t, ht, σ, hσ, r, hr, u, hu, ρ, hρ, he₁, he₃, hqp.trans hp'r,
      fun _ h ↦ hst (hus' h),
      (forced_fanSub_iff (hq := hq) (hσ := hσ) (hτ := hρ)).mpr fun G hG hqG ↦ ?_⟩
    exact ((forced_fanSub_iff (hq := hq) (hσ := hσ) (hτ := hτ)).mp hf₁ G hG hqG).trans
      ((forced_fanSub_iff (hq := hp') (hσ := hτ') (hτ := hρ)).mp hf₂ G hG (hG.upward hqG hp' hqp))
  le_one := fun c hc ↦ by
    obtain ⟨p, hp, s, hs, τ, hτ, rfl, hf⟩ := mem_fanCarrier.mp hc
    have hone : ZFSet.pair P.one (ZFSet.pair ∅ (fullTreeName P)) ∈ fanCarrier P U_name :=
      mem_fanCarrier.mpr ⟨P.one, P.one_mem_P, ∅, empty_mem_finSeqs_omega,
        fullTreeName P, fullTreeName_mem P, rfl,
        forced_fanCond (hUn := hUn) (hp := P.one_mem_P) (hs := empty_mem_finSeqs_omega)
          (hτ := fullTreeName_mem P) fun G hG _ ↦
            ⟨hfam G hG, by
              rw [val_fullTreeName hG]
              exact (familySystem (hUn.value hG) (hfam G hG)).poset.one_mem_P,
            by rw [val_fullTreeName hG]
               exact (familySystem (hUn.value hG) (hfam G hG)).stem_full⟩⟩
    exact Filling.pair_mem_pairSep.mpr ⟨hc, hone, hc, hone,
      p, hp, s, hs, τ, hτ, P.one, P.one_mem_P, ∅, empty_mem_finSeqs_omega,
      fullTreeName P, fullTreeName_mem P, rfl, rfl, P.le_one p hp,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      (forced_fanSub_iff (hq := hp) (hσ := hτ) (hτ := fullTreeName_mem P)).mpr fun _ hG _ ↦ by
        rw [val_fullTreeName hG]; exact val_nicePool_sub hG hτ⟩

/-- Ordering in `fanProdPoset`. -/
theorem fanProd_le_iff {hUn : Name P U_name}
    {hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name)}
    {c₁ c₂ : ZFSet.{u}} :
    (fanProdPoset P U_name hUn hfam).Le c₁ c₂ ↔ fanLe P U_name c₁ c₂ := by
  rw [ForcingPoset.Le, fanProdPoset, Filling.pair_mem_pairSep]
  exact ⟨fun h ↦ h.2.2, fun h ↦ ⟨h.1, h.2.1, h⟩⟩

/-- Conditions with equal stem and compatible first coordinates have a common
extension via `interTreeName`. -/
theorem fanProd_compat_same_stem {hUn : Name P U_name}
    {hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name)}
    {p₁ p₂ τ₁ τ₂ : ZFSet.{u}} (hp₁ : p₁ ∈ P.P) (hp₂ : p₂ ∈ P.P)
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hτ₁ : τ₁ ∈ nicePool P) (hτ₂ : τ₂ ∈ nicePool P)
    (hc₁ : ZFSet.pair p₁ (ZFSet.pair s τ₁) ∈ (fanProdPoset P U_name hUn hfam).P)
    (hc₂ : ZFSet.pair p₂ (ZFSet.pair s τ₂) ∈ (fanProdPoset P U_name hUn hfam).P)
    (hcp : P.Compat p₁ p₂) :
    (fanProdPoset P U_name hUn hfam).Compat
      (ZFSet.pair p₁ (ZFSet.pair s τ₁)) (ZFSet.pair p₂ (ZFSet.pair s τ₂)) := by
  obtain ⟨r, hr, hrp₁, hrp₂⟩ := hcp
  obtain ⟨_, _, _, _, _, _, he₁, hf₁⟩ := mem_fanCarrier.mp hc₁
  obtain ⟨rfl, hrest₁⟩ := ZFSet.pair_inj.mp he₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hrest₁
  obtain ⟨_, _, _, _, _, _, he₂, hf₂⟩ := mem_fanCarrier.mp hc₂
  obtain ⟨rfl, hrest₂⟩ := ZFSet.pair_inj.mp he₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hrest₂
  let σ := interTreeName P τ₁ τ₂
  have hσ : σ ∈ nicePool P :=
    interTreeName_mem (name_of_mem_nicePool hτ₁).mem (name_of_mem_nicePool hτ₂).mem
  have hσ_cond : ZFSet.pair r (ZFSet.pair s σ) ∈ fanCarrier P U_name := by
    refine mem_fanCarrier.mpr ⟨r, hr, s, hs, σ, hσ, rfl,
      forced_fanCond (hUn := hUn) (hp := hr) (hs := hs) (hτ := hσ) fun G hG hrG ↦ ?_⟩
    obtain ⟨hf₁', hT₁, hs₁⟩ := fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ₁)
      hf₁ hG (hG.upward hrG hp₁ hrp₁)
    obtain ⟨_, hT₂, hs₂⟩ := fanCond_of_forced (hUn := hUn) (hs := hs) (hτ := hτ₂)
      hf₂ hG (hG.upward hrG hp₂ hrp₂)
    refine ⟨hf₁', ?_⟩
    rw [val_interTreeName hG hτ₁ hτ₂]
    exact hs₁.inter hT₁ hs₂ hT₂
  refine ⟨ZFSet.pair r (ZFSet.pair s σ), hσ_cond, ?_, ?_⟩
  · exact fanProd_le_iff.mpr ⟨hσ_cond, hc₁, r, hr, s, hs, σ, hσ, p₁, hp₁, s, hs, τ₁, hτ₁,
      rfl, rfl, hrp₁, fun _ h ↦ h,
      (forced_fanSub_iff (hq := hr) (hσ := hσ) (hτ := hτ₁)).mpr fun _ hG _ ↦ by
        rw [val_interTreeName hG hτ₁ hτ₂]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).1⟩
  · exact fanProd_le_iff.mpr ⟨hσ_cond, hc₂, r, hr, s, hs, σ, hσ, p₂, hp₂, s, hs, τ₂, hτ₂,
      rfl, rfl, hrp₂, fun _ h ↦ h,
      (forced_fanSub_iff (hq := hr) (hσ := hσ) (hτ := hτ₂)).mpr fun _ hG _ ↦ by
        rw [val_interTreeName hG hτ₁ hτ₂]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩

/-- `fanProdPoset` is ccc whenever `P` is ccc (stems form a countable set). -/
theorem fanProd_ccc {hUn : Name P U_name}
    {hfam : ∀ G, ∀ hG : IsGeneric P G, IsFamily (M.extend P hG).carrier (val G U_name)}
    (hccc : HasCCC M.carrier P) :
    HasCCC M.carrier (fanProdPoset P U_name hUn hfam) := by
  let Q := fanProdPoset P U_name hUn hfam
  intro A hAm hanti
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hfc : IsCountableIn M.carrier (finSeqs ZFSet.omega.{u}) := isCountableIn_finSeqs_omega
  let fiber (s : ZFSet.{u}) := ZFSet.sep (fun c ↦ ∃ p ∈ P.P, ∃ τ ∈ nicePool P,
    c = ZFSet.pair p (ZFSet.pair s τ)) A
  have hfiber_cnt (s : ZFSet.{u}) (hs : s ∈ finSeqs ZFSet.omega.{u}) :
      IsCountableIn M.carrier (fiber s) := by
    have hPm := P.P_mem
    have hnp := nicePool_mem P
    have hsm : s ∈ M.carrier := trans hfm hs
    have hfm' : fiber s ∈ M.carrier := sep_mem_of_definable (by zfdef) hAm
    have hproj_mem : ZFSet.sep (fun p ↦ ∃ c ∈ fiber s, ∃ τ ∈ nicePool P,
        c = ZFSet.pair p (ZFSet.pair s τ)) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef) P.P_mem
    let B := ZFSet.sep (fun p ↦ ∃ c ∈ fiber s, ∃ τ ∈ nicePool P,
        c = ZFSet.pair p (ZFSet.pair s τ)) P.P
    have hB_anti : P.IsAntichain B := by
      refine ⟨fun p hp ↦ (ZFSet.mem_sep.mp hp).1, fun p₁ hp₁ p₂ hp₂ hne hc ↦ ?_⟩
      obtain ⟨hp₁P, c₁, hc₁f, τ₁, hτ₁, rfl⟩ := ZFSet.mem_sep.mp hp₁
      obtain ⟨hp₂P, c₂, hc₂f, τ₂, hτ₂, rfl⟩ := ZFSet.mem_sep.mp hp₂
      have hc₁A := (ZFSet.mem_sep.mp hc₁f).1
      have hc₂A := (ZFSet.mem_sep.mp hc₂f).1
      have hcne : ZFSet.pair p₁ (ZFSet.pair s τ₁) ≠ ZFSet.pair p₂ (ZFSet.pair s τ₂) :=
        fun heq ↦ hne (ZFSet.pair_inj.mp heq).1
      exact hanti.2 _ hc₁A _ hc₂A hcne
        (fanProd_compat_same_stem hp₁P hp₂P hs hτ₁ hτ₂ (hanti.1 hc₁A) (hanti.1 hc₂A) hc)
    have hBc := hccc B hproj_mem hB_anti
    have hdef_sel : Definable2 M.carrier fun c p ↦
        ∃ τ ∈ nicePool P, c = ZFSet.pair p (ZFSet.pair s τ) := by
      have hnp := nicePool_mem P
      zfdef
    obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable hfm' P.P_mem hdef_sel
      fun c hc ↦ by
        obtain ⟨-, p, hp, τ, hτ, rfl⟩ := ZFSet.mem_sep.mp hc
        exact ⟨p, hp, τ, hτ, rfl⟩
    have hgr_B : ∀ c ∈ fiber s, apply g c ∈ B := fun c hc ↦ by
      obtain ⟨τ, hτ, heq⟩ := hgr c hc
      exact ZFSet.mem_sep.mpr ⟨apply_mem_codomain hgf hc, c, hc, τ, hτ, heq⟩
    have hginj : ∀ c₁ ∈ fiber s, ∀ c₂ ∈ fiber s, apply g c₁ = apply g c₂ → c₁ = c₂ := by
      intro c₁ hc₁ c₂ hc₂ heq
      by_contra hne
      obtain ⟨τ₁, hτ₁, hce₁⟩ := hgr c₁ hc₁
      obtain ⟨τ₂, hτ₂, hce₂⟩ := hgr c₂ hc₂
      have hp₁ := apply_mem_codomain hgf hc₁
      have hc₁A := (ZFSet.mem_sep.mp hc₁).1
      have hc₂A := (ZFSet.mem_sep.mp hc₂).1
      have h1Q : ZFSet.pair (apply g c₁) (ZFSet.pair s τ₁) ∈ Q.P := hce₁ ▸ hanti.1 hc₁A
      have h2Q : ZFSet.pair (apply g c₁) (ZFSet.pair s τ₂) ∈ Q.P := heq ▸ hce₂ ▸ hanti.1 hc₂A
      have hcomp := fanProd_compat_same_stem hp₁ hp₁ hs hτ₁ hτ₂ h1Q h2Q (compat_refl P hp₁)
      rw [← hce₁, show ZFSet.pair (apply g c₁) (ZFSet.pair s τ₂) = c₂ by rw [heq]; exact hce₂.symm]
        at hcomp
      exact hanti.2 c₁ hc₁A c₂ hc₂A hne hcomp
    let B' := ZFSet.sep (fun p ↦ ∃ c ∈ fiber s, ZFSet.pair c p ∈ g) B
    have hB'm : B' ∈ M.carrier := sep_mem_of_definable (by zfdef) hproj_mem
    have hB'c : IsCountableIn M.carrier B' :=
      isCountableIn_of_subset hB'm hproj_mem ZFSet.sep_subset hBc
    obtain ⟨h, hhm, hhf, hhr⟩ := exists_selector_of_definable hB'm hfm'
      (P := fun p c ↦ ZFSet.pair c p ∈ g)
      ((Delta0Pred.pair_mem_const (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.nonempty (M := M.carrier)) hgm 1 0).toDefinable.of_iff
        fun _ _ ↦ Iff.rfl)
      fun p hp ↦ by
        obtain ⟨-, c, hc, hcp⟩ := ZFSet.mem_sep.mp hp
        exact ⟨c, hc, hcp⟩
    refine isCountableIn_of_subset hfm' (ran_mem hhm) ?_
      (CapturePatterns.values_countable hB'm hB'c hhm hhf)
    intro c hc
    have hp_pair : ZFSet.pair c (apply g c) ∈ g :=
      pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hc)
    have hpB' : apply g c ∈ B' := ZFSet.mem_sep.mpr ⟨hgr_B c hc, c, hc, hp_pair⟩
    have hc'_pair : ZFSet.pair (apply h (apply g c)) (apply g c) ∈ g := hhr (apply g c) hpB'
    have hc'_f : apply h (apply g c) ∈ fiber s := (ZFSet.pair_mem_prod.mp (hgf.1 hc'_pair)).1
    have hce : apply h (apply g c) = c :=
      hginj _ hc'_f c hc (apply_eq_of_mem (isFunction_of_isFunc hgf) hc'_pair)
    have hhp : ZFSet.pair (apply g c) (apply h (apply g c)) ∈ h :=
      pair_apply_mem (isFunction_of_isFunc hhf) ((dom_eq_of_isFunc hhf).symm ▸ hpB')
    rw [hce] at hhp
    exact mem_ran.mpr ⟨apply g c, hhp⟩
  have hdef_fib : Definable2 M.carrier fun s F ↦ F = fiber s := by
    have hPm := P.P_mem
    have hnp := nicePool_mem P
    have h : Definable2 M.carrier fun s F ↦ ∀ c ∈ M.carrier,
        c ∈ F ↔ c ∈ A ∧ ∃ p ∈ P.P, ∃ τ ∈ nicePool P, c = ZFSet.pair p (ZFSet.pair s τ) := by
      zfdef
    refine h.of_iff fun ρ hρ ↦ ?_
    constructor
    · intro hall
      exact ZFSet.ext fun c ↦ by
        by_cases hcM : c ∈ M.carrier
        · exact (hall c hcM).trans (ZFSet.mem_sep (x := A)
            (p := fun c ↦ ∃ p ∈ P.P, ∃ τ ∈ nicePool P, c = ZFSet.pair p (ZFSet.pair (ρ 0) τ))).symm
        · constructor
          · intro hcF; exact (hcM (trans (hρ 1) hcF)).elim
          · intro hcS; exact (hcM (trans hAm (ZFSet.mem_sep.mp hcS).1)).elim
    · intro heq c _
      rw [show ρ 1 = fiber (ρ 0) from heq]
      exact ZFSet.mem_sep
  obtain ⟨S, hSm, hSf, hSr⟩ := exists_selector_of_definable hfm (powersetIn_mem hAm) hdef_fib
    fun s hs ↦ by
      have hPm := P.P_mem
      have hnp := nicePool_mem P
      have hsm : s ∈ M.carrier := trans hfm hs
      exact ⟨fiber s, (mem_powersetIn hAm).mpr
        ⟨sep_mem_of_definable (by zfdef) hAm, ZFSet.sep_subset⟩, rfl⟩
  refine isCountableIn_of_subset hAm (sUnion_mem (ran_mem hSm)) ?_
    (isCountableIn_sUnion_of_isCountableIn (ran_mem hSm)
      (CapturePatterns.values_countable hfm hfc hSm hSf) fun F hF ↦ by
        obtain ⟨s, hs⟩ := mem_ran.mp hF
        have hs' := (ZFSet.pair_mem_prod.mp (hSf.1 hs)).1
        have hFeq : F = fiber s := by
          rw [← apply_eq_of_mem (isFunction_of_isFunc hSf) hs]; exact hSr s hs'
        exact hFeq ▸ hfiber_cnt s hs')
  intro c hc
  obtain ⟨p, hp, s, hs, τ, hτ, rfl, -⟩ := mem_fanCarrier.mp (hanti.1 hc)
  have hcf : ZFSet.pair p (ZFSet.pair s τ) ∈ fiber s :=
    ZFSet.mem_sep.mpr ⟨hc, p, hp, τ, hτ, rfl⟩
  exact ZFSet.mem_sUnion.mpr ⟨fiber s, mem_ran.mpr ⟨s,
    (hSr s hs) ▸ pair_apply_mem (isFunction_of_isFunc hSf) ((dom_eq_of_isFunc hSf).symm ▸ hs)⟩,
    hcf⟩

end TopologyByExample.Forcing.CaptureTheta
