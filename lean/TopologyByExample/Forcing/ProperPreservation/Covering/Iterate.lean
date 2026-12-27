/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Covering.Limit
public import TopologyByExample.Forcing.ProperPreservation.Covering.Names
public import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Catching functions in countable support iterations

If each iterand of a proper countable support iteration from stage `d` on catches functions over the
preceding model, for a size system of the ground model and a class of bounds given at stage `d`,
then the extension at each later stage catches functions over the extension at stage `d`.

## Main results

* `between_limit`: the property at limit stages.
* `between_iteration`: the property at all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation.Covering

open TransitiveModel PPointLimit PartitionForcing

/-- A class of bounding relations in each generic extension by `R`, closed under `subsections`, such
that each of its members lies below a relation with a name which is in the class in every generic
extension. -/
structure BoundSystem {M : CTM.{u}} (R : ForcingPoset M.carrier) where
  /-- The relation is a bound in the extension by the filter. -/
  Bound : Set ZFSet.{u} → ZFSet.{u} → Prop
  subsections : ∀ {G X F}, X ∈ M.carrier → Bound G F → Bound G (subsections M.carrier X F)
  name : ∀ {G X F} (hG : IsGeneric R G), X ∈ M.carrier → F ∈ (M.extend _ hG).carrier →
    F ⊆ ZFSet.prod ZFSet.omega X → Bound G F → ∃ B ∈ M.carrier,
      B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod R.P X) ∧ (∀ n x, ZFSet.pair n x ∈ F → Reads G B n x) ∧
        ∀ H, IsGeneric R H → Bound H (read H X B)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {𝒲 : SizeSystem M.carrier}
  {β d k X B ε ρ δ σ γ : ZFSet.{u}} {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ}
  {hd : d ∈ insert κ κ} {𝓑 : BoundSystem (P S hd)} {G : Set ZFSet.{u}} {c : ℕ → ℕ}

/-- The extension at stage `k` catches functions over the extension at stage `d`. -/
@[expose] def Between (𝒲 : SizeSystem M.carrier) (S : CSIterSpec M κ) {d k : ZFSet.{u}}
    (hd : d ∈ insert κ κ) (𝓑 : BoundSystem (P S hd)) (hk : k ∈ insert κ κ) (hdk : d ⊆ k) : Prop :=
  HoldsBetween S (fun H ↦ Catches 𝒲 (𝓑.Bound H)) hd hk hdk

/-- The names with sections of allowed sizes form a scheme. -/
theorem SizeSystem.scheme (hX : X ∈ M.carrier) (hB : B ∈ M.carrier) (hc : Width M.carrier c ε)
    (hcg : Grows c) (hρ : 𝒲.Wide ρ) (hσ : σ ∈ M.carrier) (hγ' : γ ∈ M.carrier)
    (hσ0 : ∀ n, Allows σ n 0)
    (hγ : ∀ n a b, Allows ρ n a → Allows σ n b → Allows γ n (a + (c n - 1) * b)) :
    Scheme (P S hd) X c ε (Named (P S hd) X ρ B) (Small (P S hd) X (Narrow M.carrier σ))
      (Small (P S hd) X (Narrow M.carrier γ)) where
  width := hc
  grows := hcg
  defA := definable_named hX (𝒲.mem hρ) hB
  defC := definable_small hX (definable_narrow hσ)
  defE := definable_small hX (definable_narrow hγ')
  memA h := h.1.mem_names hX
  memC h := h.mem_names hX
  memE h := h.mem_names hX
  mixture j Z₁ Z₂ h₁ h₂ := by
    obtain ⟨Z, hZ, key⟩ := h₁.1.mixture hX hc.mem (trans omega_mem (zfNat_mem_omega j)) h₂.1
    refine ⟨Z, ⟨hZ, fun n hn w hw x hx h ↦ ?_⟩, key⟩
    by_cases ht : Thr ε (zfNat j) n
    · exact h₁.2 n hn w hw x hx (((key n hn _).1 ht).mp h)
    · exact h₂.2 n hn w hw x hx (((key n hn _).2 ht).mp h)
  capture hm hZN hZ := exists_capture hX hc hcg (𝒲.mem hρ) hσ hσ0 hγ hm hZN hZ.1

/-- If functions are caught, they are captured by names. -/
theorem Between.captures {hdk : d ⊆ k} (h : Between 𝒲 S hd 𝓑 hk hdk) (hρ : 𝒲.Wide ρ)
    (hX : X ∈ M.carrier) (hB : B ∈ M.carrier)
    (hBs : B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X))
    (hBb : ∀ H, IsGeneric (P S hd) H → 𝓑.Bound H (read H X B)) :
    Captures S hk X B (Named (P S hd) X ρ B) := fun G hG f hf hfun hfB ↦ by
  have hH := csIter_generic_restrict S hd hk hdk hG
  obtain ⟨T, hT, hfT⟩ := h G hG ρ hρ X hX _ (read_mem hH hX hB) read_sub (hBb _ hH) f hf hfun
    fun z hz ↦ by
      obtain ⟨n, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
      exact (mem_read hBs).mpr ((reads_restrict hBs).mpr (hfB n x hz))
  obtain ⟨Z, hZ, hZT⟩ := hT.exists_name (𝒲.mem hρ) (fun n ↦ (𝒲.one hρ n).mono zero_le_one) hX hH
  obtain ⟨Z', hZ', h'⟩ := exists_named hZ hX hB hH
  exact ⟨Z', hZ', fun n x hx ↦ (reads_restrict hZ'.1.sub).mp (h' n x ((hZT n x).mpr (hfT hx))
    ((reads_restrict hBs).mpr (hfB n x hx)))⟩

/-- If functions are caught, sequences of names are covered by names. -/
theorem Between.coversSequences {hdk : d ⊆ k} (h : Between 𝒲 S hd 𝓑 hk hdk) (hρ : 𝒲.Wide ρ)
    (hc : Width M.carrier c ε) (hδ : δ ∈ M.carrier) (hσ : σ ∈ M.carrier) (hσ0 : ∀ n, Allows σ n 0)
    (hcδ : ∀ n b, Allows ρ n b → Allows δ n (c n * b))
    (hmul : ∀ n a b, Allows ρ n a → Allows δ n b → Allows σ n (a * b))
    (hX : X ∈ M.carrier) (hB : B ∈ M.carrier)
    (hBs : B ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod (P S hd).P X))
    (hBb : ∀ H, IsGeneric (P S hd) H → 𝓑.Bound H (read H X B)) :
    CoversSequences S hk ε (Named (P S hd) X ρ B) (Small (P S hd) X (Narrow M.carrier σ)) := by
  intro G hG e he a ha hea
  let W := (M.extend _ hG).carrier
  let H := {p | p ∈ (P S hd).P ∧ p ∈ G}
  have hH : IsGeneric (P S hd) H := csIter_generic_restrict S hd hk hdk hG
  have hVW : M.carrier ⊆ W := subset_genericExtension _ hG.one_mem
  have hXW := hVW hX
  have hYW := hVW (names_mem (Q := P S hd) hX)
  have hGW : genericSet (P S hk) G ∈ W := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgs {t} : t ∈ genericSet (P S hk) G ↔ t ∈ G := mem_genericSet hG.subset
  have htW := definable_thr (hVW hc.mem)
  let U := ZFSet.pairSep (fun n x ↦ ∃ j ∈ ZFSet.omega.{u}, Thr ε j n ∧ ∃ Z' ∈
    names (P S hd) X, ZFSet.pair j Z' ∈ e ∧ ∃ v ∈ genericSet (P S hk) G,
      ZFSet.pair n (ZFSet.pair v x) ∈ Z') ZFSet.omega X
  have hU : U ∈ W := pairSep_mem (by zfdef [htW]) omega_mem hXW
  have hUX : U ⊆ ZFSet.prod ZFSet.omega X := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  have hUi {n : ℕ} {x} : ZFSet.pair (zfNat n) x ∈ U ↔
      ∃ j : ℕ, Thr ε (zfNat j) (zfNat n) ∧ Reads G (a j) (zfNat n) x := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, j, hj, hthr, Z', -, hjZ, v, hv, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain rfl := (hea j Z').mp hjZ
      exact ⟨j, hthr, v, hgs.mp hv, h⟩
    · rintro ⟨j, hthr, v, hv, h⟩
      have hs := (ha j).1.sub h
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _,
        (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp hs).2).2, rfl,
        _, zfNat_mem_omega j, hthr, _, (ha j).1.mem_names hX, (hea j _).mpr rfl, v, hgs.mpr hv, h⟩
  have hUs : Sized W δ X U := ⟨hU, hUX, fun n ↦ by
    have hsub : slice U n ⊆ ⋃ j ∈ Finset.range (c n), slice (read H X (a j)) n := fun x hx ↦ by
      obtain ⟨j, hj, h⟩ := hUi.mp hx
      exact Set.mem_biUnion (x := j) (Finset.mem_range.mpr ((hc.thr_iff j n).mp hj n le_rfl))
        ((mem_read (ha j).1.sub).mpr ((reads_restrict (ha j).1.sub).mpr h))
    obtain ⟨b, hb, hK⟩ := exists_biUnion_le (P := Allows ρ n) ⟨1, 𝒲.one hρ n⟩ (Finset.range (c n))
      (fun j ↦ slice (read H X (a j)) n) fun j _ ↦ ((ha j).1.sized (𝒲.mem hρ) hX hH).bound n
    rw [Finset.card_range] at hK
    exact ⟨_, hcδ n b hb, (Set.encard_le_encard hsub).trans hK⟩⟩
  have hUB : U ⊆ read H X B := fun z hz ↦ by
    obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hUX hz)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨j, -, h⟩ := hUi.mp hz
    exact (mem_read hBs).mpr
      ((ha j).2.reads (ha j).1.sub hH ((reads_restrict (ha j).1.sub).mpr h))
  have := (M.extend _ hG).model
  have := (M.extend _ hH).model
  obtain ⟨T₀, hT₀, hUT⟩ := Catches.cover (V := (M.extend _ hH).carrier)
    (W := (M.extend _ hG).carrier) (subset_genericExtension _ hH.one_mem)
    (restrict_extension_subset hdk hG) (h G hG) hρ hδ hmul hX (read_mem hH hX hB)
    (𝓑.subsections hX (hBb _ hH)) hUs hUB
  obtain ⟨T, hT, hTT⟩ := hT₀.exists_name hσ hσ0 hX hH
  exact ⟨T, hT, fun i ↦ ⟨i, le_rfl, fun n x ht h ↦ (reads_restrict hT.sub).mp
    ((hTT _ x).mpr (hUT (hUi.mpr ⟨i, ht, h⟩)))⟩⟩

/-- **Catching at limits.** If all stages between `d` and a limit stage of a proper countable
support iteration catch functions over stage `d`, so does the limit stage. -/
theorem between_limit (hprop : CSIterAllProper M S) (hdβ : d ∈ β) (hdb : d ⊆ β)
    (hlim : ∀ k ∈ β, insert k k ∈ β)
    (h : ∀ k ∈ β, ∀ (hk : k ∈ insert κ κ) (hdk : d ⊆ k), Between 𝒲 S hd 𝓑 hk hdk) :
    Between 𝒲 S hd 𝓑 hβ hdb := by
  intro G hG γ hγ X hX F hF hFX hFb f hf hfun hfF
  have hH := csIter_generic_restrict S hd hβ hdb hG
  obtain ⟨c, ε, ρ, δ, σ, hc, hcg, hρ, hδ, hσ, hcδ, hmul, hγs, -⟩ := 𝒲.root hγ
  obtain ⟨B, hB, hBs, hFB, hBb⟩ := 𝓑.name hH hX hF hFX hFb
  have hρ0 n : Allows ρ n 0 := (𝒲.one hρ n).mono zero_le_one
  have hσ0 n : Allows σ n 0 := by simpa using hmul n 0 _ (hρ0 n) (hcδ n 0 (hρ0 n))
  obtain ⟨Z, hZ, hfZ⟩ := captures_limit (𝒲.scheme hX hB hc hcg hρ hσ (𝒲.mem hγ) hσ0 hγs)
    hprop hdβ hlim hX hB hBs (fun k hkβ hk hdk ↦ ⟨(h k hkβ hk hdk).captures hρ hX hB hBs hBb,
      (h k hkβ hk hdk).coversSequences hρ hc hδ hσ hσ0 hcδ hmul hX hB hBs hBb⟩) G hG f hf hfun
      fun n x hx ↦ (reads_restrict hBs).mp (hFB n x (hfF hx))
  refine ⟨_, hZ.sized (𝒲.mem hγ) hX hH, fun z hz ↦ ?_⟩
  obtain ⟨n, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact (mem_read hZ.sub).mpr ((reads_restrict hZ.sub).mpr (hfZ n x hz))

/-- **Catching in iterations.** If each iterand of a proper countable support iteration from stage
`d` on catches functions over the preceding model, for a class of bounds given at stage `d`, then
the extension at any later stage catches functions over the extension at stage `d`. -/
theorem between_iteration (hprop : CSIterAllProper M S) :
    ∀ β (hβ : β ∈ insert κ κ) d (hd : d ∈ insert κ κ) (𝓑 : BoundSystem (P S hd)),
      (∀ γ (hγ : γ ∈ κ), d ⊆ γ → ∀ K (hK : IsGeneric (P S (ZFSet.mem_insert_of_mem κ hγ)) K),
        ∀ H (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H),
          Catches 𝒲 (𝓑.Bound {p | p ∈ (P S hd).P ∧ p ∈ K}) (M.extend _ hK).carrier
            ((M.extend _ hK).extend _ hH).carrier) →
        ∀ hdb : d ⊆ β, Between 𝒲 S hd 𝓑 hβ hdb :=
  fun β hβ _ hd 𝓑 hS ↦ holdsBetween_of_steps (R := fun H ↦ Catches 𝒲 (𝓑.Bound H)) hd
    (fun _ _ ↦ .of_no_new fun _ _ _ hf _ ↦ hf)
    (fun hMV hVW h₁ h₂ ↦ h₁.trans hMV hVW (fun _ hX _ ↦ 𝓑.subsections hX) h₂) hS
    (fun _ _ hdβ hl hdb h ↦ between_limit hprop hdβ hdb hl h) β hβ

end TopologyByExample.Forcing.ProperPreservation.Covering
