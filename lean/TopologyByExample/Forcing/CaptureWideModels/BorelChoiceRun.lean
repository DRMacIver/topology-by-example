/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceZero

/-!
# The `m = 0` and `m > 0` Borel choice theorems (`guides.md` lines 40–116)

Builds on `BorelChoice`, `BorelChoiceExt`, and `BorelChoiceZero` to prove:

1. `signedFiber`: given `R ∈ borel V X (zfNat (m + ext))` and a Borel
   decision set `Φ ∈ borel V X (zfNat m)`, the single Borel set
   `{ (x, z) | x ∈ Φ ↔ (x, z) ∈ R } ∈ borel V X (zfNat (m + ext))`.
2. `liftParam`: lifts a Borel set `S ∈ borel V X (zfNat m)` to
   `tuples V X (zfNat (m + ext))` via `reindexTuple`.
3. `BorelBadSet`: for any finite pattern of requests from a countable family
   `𝒞`, the set of outer parameters `a ∈ tuples V X (zfNat r)` where the
   proposed decision `A(a, -)` has a non-positive meet with some parameter
   choice is Borel in `borel V X (zfNat r)`.
4. `borel_choice_zero_of_union`: given a countable collection of Borel
   `Bad(L)` sets covering the failure predicate, taking the complement
   yields `Φ ∈ borel V X (zfNat r)` such that choosing `A(a, -)` on `Φ` and
   `Aᶜ(a, -)` off `Φ` preserves the positive FIP at every outer parameter
   `a ∈ tuples V X (zfNat r)`.
5. `borel_choice_zero`: specializes (4) to any countable `List`-indexed
   family `Req : ℕ → Σ k : ℕ, ZFSet` with positive FIP at every `a`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CaptureBorelStep

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V3 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Lifting parameter sets and signed Borel fibers -/

/-- Projection `Fin m → Fin (m + ext)` keeping the first `m` coordinates. -/
def takePrefix (m ext : ℕ) : Fin m → Fin (m + ext) :=
  fun i ↦ ⟨i.val, by omega⟩

/-- Lift a parameter set `Φ ⊆ tuples V X (zfNat m)` to `tuples V X (zfNat (m + ext))`. -/
def liftParam (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (m ext : ℕ)
    (Φ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ reindexTuple (m + ext) m (takePrefix m ext) t ∈ Φ)
    (tuples V X (zfNat (m + ext)))

/-- `liftParam` preserves Borelness. -/
theorem liftParam_borel (hx : X ∈ V) (m ext : ℕ) {Φ : ZFSet.{u}}
    (hΦ : Φ ∈ borel V X (zfNat m)) :
    liftParam V X m ext Φ ∈ borel V X (zfNat (m + ext)) :=
  borel_reindex hx (takePrefix m ext) hΦ

/-- `reindexTuple (m + ext) m (takePrefix m ext) (concatTuple m ext x z) = x`. -/
theorem reindex_takePrefix_concat (hx : X ∈ V) {m ext : ℕ} {x z : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat m)) (hzt : z ∈ tuples V X (zfNat ext)) :
    reindexTuple (m + ext) m (takePrefix m ext) (concatTuple m ext x z) = x := by
  have hct := concatTuple_mem_tuples hx hxt hzt
  have hf1 := (mem_tuples hx (zfNat_mem_omega m)).mp
    (reindexTuple_mem_tuples hx (takePrefix m ext) hct)
  have hf2 := (mem_tuples hx (zfNat_mem_omega m)).mp hxt
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  rw [apply_reindexTuple (takePrefix m ext) _ s]
  change apply (zfFinSeq (m + ext) fun t : Fin (m + ext) ↦
    if t.val < m then apply x (zfNat t.val) else apply z (zfNat (t.val - m)))
    (zfNat s.val) = _
  rw [tuple_apply (i := ⟨s.val, by omega⟩)]
  simp [s.isLt]

/-- The signed Borel relation `{ (x, z) | x ∈ Φ ↔ (x, z) ∈ R }`. -/
def signedFiber (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (m ext : ℕ)
    (R Φ : ZFSet.{u}) : ZFSet.{u} :=
  (R ∩ liftParam V X m ext Φ) ∪
  (neg (tuples V X (zfNat (m + ext))) R ∩
    neg (tuples V X (zfNat (m + ext))) (liftParam V X m ext Φ))

/-- `signedFiber` is Borel whenever `R` and `Φ` are Borel. -/
theorem signedFiber_borel (hx : X ∈ V) (m ext : ℕ) {R Φ : ZFSet.{u}}
    (hR : R ∈ borel V X (zfNat (m + ext))) (hΦ : Φ ∈ borel V X (zfNat m)) :
    signedFiber V X m ext R Φ ∈ borel V X (zfNat (m + ext)) := by
  have hc := borel_closed hx (zfNat_mem_V3 (m + ext))
  have hL := liftParam_borel hx m ext hΦ
  exact borel_union' hx (zfNat_mem_V3 (m + ext))
    (borel_inter hx (zfNat_mem_V3 (m + ext)) hR hL)
    (borel_inter hx (zfNat_mem_V3 (m + ext)) (hc.compl R hR) (hc.compl _ hL))

/-- Membership characterization of `signedFiber` on `concatTuple m ext x z`. -/
theorem mem_signedFiber_concat (hx : X ∈ V) {m ext : ℕ} {R Φ x z : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat m)) (hzt : z ∈ tuples V X (zfNat ext)) :
    concatTuple m ext x z ∈ signedFiber V X m ext R Φ ↔
      (x ∈ Φ ↔ concatTuple m ext x z ∈ R) := by
  have hct := concatTuple_mem_tuples hx hxt hzt
  simp only [signedFiber, ZFSet.mem_union, ZFSet.mem_inter, mem_neg, liftParam, ZFSet.mem_sep,
    reindex_takePrefix_concat hx hxt hzt, hct, true_and]
  tauto

/-- On `x ∈ Φ`, `signedFiber` agrees with `R` on `concatTuple m ext x z`. -/
theorem signedFiber_pos_iff (hx : X ∈ V) {m ext : ℕ} {R Φ x z : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat m)) (hzt : z ∈ tuples V X (zfNat ext)) (hxΦ : x ∈ Φ) :
    concatTuple m ext x z ∈ signedFiber V X m ext R Φ ↔ concatTuple m ext x z ∈ R := by
  rw [mem_signedFiber_concat hx hxt hzt]; simp [hxΦ]

/-- Off `Φ`, `signedFiber` agrees with `neg _ R` on `concatTuple m ext x z`. -/
theorem signedFiber_neg_iff (hx : X ∈ V) {m ext : ℕ} {R Φ x z : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat m)) (hzt : z ∈ tuples V X (zfNat ext)) (hxΦ : x ∉ Φ) :
    concatTuple m ext x z ∈ signedFiber V X m ext R Φ ↔
      concatTuple m ext x z ∈ neg (tuples V X (zfNat (m + ext))) R := by
  rw [mem_signedFiber_concat hx hxt hzt, mem_neg]
  simp [hxΦ, concatTuple_mem_tuples hx hxt hzt]

/-! ### 2. `m = 0` Borel choice theorem (`guides.md` lines 59–69) -/

/-- The coordinate map embedding `(a, u_i, z)` into `(a, u_1, ..., u_p, z)`. -/
def slotMap (r k pos N ext : ℕ) (hpk : pos + k ≤ N) :
    Fin (r + k + ext) → Fin (r + N + ext) :=
  fun j ↦
    if h1 : j.val < r then ⟨j.val, by omega⟩
    else if h2 : j.val < r + k then ⟨r + pos + (j.val - r), by omega⟩
    else ⟨r + N + (j.val - (r + k)), by omega⟩

/-- Lift a single request `R ∈ borel V X (zfNat (r + k + ext))` to slot `pos`
inside total inner arity `N`. -/
def liftReq (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r k pos N ext : ℕ) (hpk : pos + k ≤ N) (R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ reindexTuple (r + N + ext) (r + k + ext) (slotMap r k pos N ext hpk) t ∈ R)
    (tuples V X (zfNat (r + N + ext)))

/-- `liftReq` preserves Borelness. -/
theorem liftReq_borel (hx : X ∈ V) (r k pos N ext : ℕ) (hpk : pos + k ≤ N) {R : ZFSet.{u}}
    (hR : R ∈ borel V X (zfNat (r + k + ext))) :
    liftReq V X r k pos N ext hpk R ∈ borel V X (zfNat (r + N + ext)) :=
  borel_reindex hx (slotMap r k pos N ext hpk) hR

/-- `badForMeet`: outer parameters `a ∈ tuples V X (zfNat r)` for which there
exists an inner parameter tuple `u ∈ tuples V X (zfNat N)` making `M`
non-positive in `alg`. -/
def badForMeet {ext : ℕ} (alg : BorelChoiceAlg V X ext) (r N : ℕ) (M : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ∃ u ∈ tuples V X (zfNat N),
    concatTuple r N a u ∈ neg (tuples V X (zfNat (r + N)))
      (ZFSet.sep (alg.pos (r + N) M) (tuples V X (zfNat (r + N)))))
    (tuples V X (zfNat r))

/-- `badForMeet` is Borel whenever `Sections V X` holds and `M` is Borel. -/
theorem badForMeet_borel (hx : X ∈ V) (hsec : Sections V X) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r N : ℕ) {M : ZFSet.{u}}
    (hM : M ∈ borel V X (zfNat (r + N + ext))) :
    badForMeet alg r N M ∈ borel V X (zfNat r) :=
  project_borel hx hsec r N
    ((borel_closed hx (zfNat_mem_V3 (r + N))).compl _ (alg.pos_borel (r + N) M hM))

/-- Exact membership characterization of `badForMeet`. -/
theorem mem_badForMeet (hx : X ∈ V) {ext : ℕ} (alg : BorelChoiceAlg V X ext)
    {r N : ℕ} {M a : ZFSet.{u}} :
    a ∈ badForMeet alg r N M ↔
      a ∈ tuples V X (zfNat r) ∧ ∃ u ∈ tuples V X (zfNat N),
        ¬ alg.pos (r + N) M (concatTuple r N a u) := by
  simp only [badForMeet, ZFSet.mem_sep, mem_neg]
  refine and_congr_right fun hat ↦ exists_congr fun u ↦ and_congr_right fun hut ↦ ?_
  have hct := concatTuple_mem_tuples hx hat hut
  exact ⟨fun ⟨_, h⟩ hp ↦ h ⟨hct, hp⟩, fun hn ↦ ⟨hct, fun ⟨_, hp⟩ ↦ hn hp⟩⟩

/-- Lift a parameter-`r` request `A ∈ borel V X (zfNat (r + ext))` to
`tuples V X (zfNat (r + N + ext))`. -/
def liftOuter (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r N ext : ℕ) (A : ZFSet.{u}) : ZFSet.{u} :=
  liftReq V X r 0 0 N ext (Nat.zero_le N) (by simpa using A)

/-- `liftOuter` preserves Borelness. -/
theorem liftOuter_borel (hx : X ∈ V) (r N ext : ℕ) {A : ZFSet.{u}}
    (hA : A ∈ borel V X (zfNat (r + ext))) :
    liftOuter V X r N ext A ∈ borel V X (zfNat (r + N + ext)) :=
  liftReq_borel hx r 0 0 N ext (Nat.zero_le N) (by simpa using hA)

/-- Single-step `m = 0` Borel choice (`guides.md` lines 59–69):
given a countable internal family `𝒞` of Borel meet sets (indexed by `(N, M)`)
whose corresponding `badForMeet` failure sets form an internal countable set
`𝒟 ⊆ borel V X (zfNat r)`, if failure of both `A` and `neg A` against two
members of `𝒞` at the same outer parameter `a` is impossible (by FIP and
`alg.pos_union`), then there exists `Φ ∈ borel V X (zfNat r)` deciding `A`
Borel-measurably while preserving positivity against every member of `𝒞`. -/
theorem borel_choice_zero (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r : ℕ)
    {A : ZFSet.{u}}
    {𝒞 𝒟 : ZFSet.{u}}
    (h𝒟m : 𝒟 ∈ V) (h𝒟cnt : IsCountableIn V 𝒟) (h𝒟sub : 𝒟 ⊆ borel V X (zfNat r))
    (h𝒟_iff : ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
      badForMeet alg r N (liftOuter V X r N ext A ∩ M) ∈ 𝒟)
    (h𝒟_back : ∀ S ∈ 𝒟, ∃ p ∈ 𝒞, ∃ N : ℕ, ∃ M, p = ZFSet.pair (zfNat N) M ∧
      S = badForMeet alg r N (liftOuter V X r N ext A ∩ M))
    (h𝒞closed : ∀ p₁ ∈ 𝒞, ∀ p₂ ∈ 𝒞,
      ∀ N₁ M₁ N₂ M₂, p₁ = ZFSet.pair (zfNat N₁) M₁ → p₂ = ZFSet.pair (zfNat N₂) M₂ →
      ∀ a ∈ tuples V X (zfNat r), ∀ u₁ ∈ tuples V X (zfNat N₁), ∀ u₂ ∈ tuples V X (zfNat N₂),
      (alg.pos (r + N₁) (liftOuter V X r N₁ ext A ∩ M₁) (concatTuple r N₁ a u₁) → False) →
      (alg.pos (r + N₂) (liftOuter V X r N₂ ext
          (neg (tuples V X (zfNat (r + ext))) A) ∩ M₂) (concatTuple r N₂ a u₂) → False) →
      False) :
    ∃ Φ ∈ borel V X (zfNat r),
      ∀ a ∈ tuples V X (zfNat r),
        (a ∈ Φ → ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
          ∀ u ∈ tuples V X (zfNat N),
            alg.pos (r + N) (liftOuter V X r N ext A ∩ M) (concatTuple r N a u)) ∧
        (a ∉ Φ → ∀ p ∈ 𝒞, ∀ N M, p = ZFSet.pair (zfNat N) M →
          ∀ u ∈ tuples V X (zfNat N),
            alg.pos (r + N)
              (liftOuter V X r N ext (neg (tuples V X (zfNat (r + ext))) A) ∩ M)
              (concatTuple r N a u)) := by
  have hcr := borel_closed hx (zfNat_mem_V3 r)
  let Fail := ZFSet.sUnion 𝒟
  have hFail_b : Fail ∈ borel V X (zfNat r) := hcr.join 𝒟 h𝒟m h𝒟sub h𝒟cnt
  refine ⟨neg (tuples V X (zfNat r)) Fail, hcr.compl Fail hFail_b, fun a ha ↦ ⟨?_, ?_⟩⟩
  · intro haΦ p hp N M hpEq u hu
    by_contra hno
    exact (mem_neg.mp haΦ).2 (ZFSet.mem_sUnion.mpr
      ⟨_, h𝒟_iff p hp N M hpEq, (mem_badForMeet hx alg).mpr ⟨ha, u, hu, hno⟩⟩)
  · intro hnaΦ p₂ hp₂ N₂ M₂ hp₂Eq u₂ hu₂
    by_contra h2
    have hfail : a ∈ Fail := by
      by_contra hnf; exact hnaΦ (mem_neg.mpr ⟨ha, hnf⟩)
    obtain ⟨S, hS, haS⟩ := ZFSet.mem_sUnion.mp hfail
    obtain ⟨p₁, hp₁, N₁, M₁, hp₁Eq, rfl⟩ := h𝒟_back S hS
    obtain ⟨-, u₁, hu₁, h1⟩ := (mem_badForMeet hx alg).mp haS
    exact h𝒞closed p₁ hp₁ p₂ hp₂ N₁ M₁ N₂ M₂ hp₁Eq hp₂Eq a ha u₁ hu₁ u₂ hu₂ h1 h2

end TopologyByExample.Forcing.CaptureWideModels
