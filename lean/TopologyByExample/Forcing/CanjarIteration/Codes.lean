/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Internal.Selector
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Poset.Generic
import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic

/-!
# Codes for relations on the natural numbers, and increasing families

A family `B` of functions on the natural numbers, or of relations between them, may increase modulo
finite sets (`CanjarIteration.Increasing`). A member of the family is hit by a relation if the two
meet infinitely often (`Codes.Hits`). If countable sets of indices are bounded, then one member is
hit by countably many relations each of which hits some member (`Codes.exists_uniform`).

A relation on the natural numbers in a generic extension has a name which is a set of pairs of a
pair of natural numbers and a condition (`Codes.IsCode`). Some condition in the generic filter
decides that the named relation avoids a given set (`Codes.IsCode.exists_avoid`), or that it is
total (`Codes.IsCode.exists_forces_total`).

These lemmas are used to show that finite support iterations keep unbounded families.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

/-- The family increases modulo finite sets. -/
@[expose] def Increasing (O B : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
    ∀ v, ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ZFSet.pair η (ZFSet.pair n v) ∈ B

namespace Codes

/-- The member `ξ` of the family is hit infinitely often by a relation. -/
@[expose] def Hits (B ξ : ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
    P n v ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B

/-- A relation which contains a hitting one is hitting. -/
theorem Hits.mono {B ξ : ZFSet.{u}} {P Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Hits B ξ P) (hPQ : ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, P n v → Q n v) :
    Hits B ξ Q := fun m hm ↦
  let ⟨n, hn, hmn, v, hv, hP, hB⟩ := h m hm
  ⟨n, hn, hmn, v, hv, hPQ n hn v hv hP, hB⟩

/-- Later members of the family are hit too. -/
theorem Hits.up {O B ξ η : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hB : Increasing O B) (hξ : ξ ∈ O) (hη : η ∈ O) (hlt : ξ ∈ η) (h : Hits B ξ P) :
    Hits B η P := by
  intro m hm
  obtain ⟨k, hk, hkB⟩ := hB ξ hξ η hη hlt
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, hn, hmn, v, hv, hP, h⟩ := h _ (zfNat_mem_omega (max a b))
  exact ⟨n, hn, fun x hx ↦ hmn (zfNat_subset_iff.mpr (le_max_left a b) hx), v, hv, hP,
    hkB n hn (fun x hx ↦ hmn (zfNat_subset_iff.mpr (le_max_right a b) hx)) v h⟩

theorem pair_apply {f a b x : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) (hx : x ∈ a) :
    ZFSet.pair x (apply f x) ∈ f := by
  obtain ⟨y, hy, -⟩ := hf.2 x hx
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hy]

/-- One member of the family is hit by countably many relations. -/
theorem exists_uniform {N : Set ZFSet.{u}} [TransitiveModel N] {O B S W : ZFSet.{u}}
    (hB : B ∈ N) (hO : O ∈ N)
    (hreg : ∀ K ∈ N, IsCountableIn N K → K ⊆ O → ∃ β ∈ O, K ⊆ β) (hinc : Increasing O B)
    (hS : S ∈ N) (hSc : IsCountableIn N S) (hW : W ∈ N) (h : ∀ γ ∈ S, ∃ ξ ∈ O,
      Hits B ξ fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W) :
    ∃ β ∈ O, ∀ η ∈ O, β ⊆ η → ∀ γ ∈ S,
      Hits B η fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W := by
  have hωN : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (I := S) (B := O)
    (P := fun γ ξ ↦ Hits B ξ fun n v ↦ ZFSet.pair γ (ZFSet.pair n v) ∈ W) hS hO (by
      unfold Definable2 Hits
      zfdef) h
  have hrs : ran F ⊆ O := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2
  obtain ⟨β, hβ, hβF⟩ := hreg _ (ran_mem hF)
    (hasInjectionIn_trans (ran_mem hF) hS hωN (hasInjectionIn_ran_of_func hS hF hFf) hSc) hrs
  refine ⟨β, hβ, fun η hη hle γ hγ ↦ ?_⟩
  have hv := apply_mem_codomain hFf hγ
  exact (hFs γ hγ).up hinc hv hη (hle (hβF (mem_ran.mpr
    ⟨γ, pair_apply hFf hγ⟩)))

section Poset

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set of pairs of a pair of natural numbers and a condition, used as a name for a relation on
the natural numbers. -/
structure IsCode (P : ForcingPoset M) (Γ : ZFSet.{u}) : Prop where
  mem : Γ ∈ M
  sub : ∀ n v q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ →
    n ∈ ZFSet.omega.{u} ∧ v ∈ ZFSet.omega.{u} ∧ q ∈ P.P

/-- A condition that decides that no member of `Z` belongs to the named relation. -/
theorem IsCode.exists_avoid {P : ForcingPoset M} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {Z p : ZFSet.{u}} (hZ : Z ∈ M) (hp : p ∈ G)
    (hav : ∀ n v, ZFSet.pair n v ∈ Z → ∀ q ∈ G, ZFSet.pair (ZFSet.pair n v) q ∉ Γ) :
    ∃ r ∈ G, P.Le r p ∧ ∀ n v, ZFSet.pair n v ∈ Z → ∀ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ →
      ¬ P.Compat r q := by
  have hΓ := h.mem
  have hP := P.P_mem
  have hle := P.le_mem
  let E := ZFSet.sep (fun r ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair n v ∈ Z ∧
    ∃ q ∈ P.P, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) P.P
  have hE : E ∈ M := by
    refine sep_mem' hP ?_
    zfdef
  obtain ⟨r, hr, hrp, hav'⟩ := b3_exists_cond_avoiding_of_generic P hG hp hE fun r hr hrG ↦ by
    obtain ⟨hrP, n, -, v, -, hZ, q, hq, hjq, hle⟩ := ZFSet.mem_sep.mp hr
    exact hav n v hZ q (hG.upward hrG hq hle) hjq
  refine ⟨r, hr, hrp, fun n v hZ q hjq ⟨s, hs, hsr, hsq⟩ ↦ ?_⟩
  obtain ⟨hn, hv, hq⟩ := h.sub n v q hjq
  exact hav' s hs hsr (ZFSet.mem_sep.mpr ⟨hs, n, hn, v, hv, hZ, q, hq, hjq, hsq⟩)

/-- A condition that forces the named relation to be total. -/
theorem IsCode.exists_forces_total {P : ForcingPoset M} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : ∀ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ∃ q ∈ G,
      ZFSet.pair (ZFSet.pair n v) q ∈ Γ) :
    ∃ p ∈ G, ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ P.P, P.Le r p → ∃ v ∈ ZFSet.omega.{u},
      ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ P.Compat r q := by
  have hΓ := h.mem
  have hP := P.P_mem
  have hle := P.le_mem
  let E := ZFSet.sep (fun r ↦ ∃ n ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u}, ∀ q ∈ P.P,
    ZFSet.pair (ZFSet.pair n v) q ∈ Γ →
      ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s q ∈ P.le) P.P
  have hE : E ∈ M := by
    refine sep_mem' hP ?_
    zfdef
  obtain ⟨p, hp, -, hav⟩ := b3_exists_cond_avoiding_of_generic P hG hG.one_mem hE
    fun r hr hrG ↦ by
      obtain ⟨-, n, hn, hno⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨v, hv, q, hq, hjq⟩ := ho n hn
      obtain ⟨s, hs, hsr, hsq⟩ := hG.directed hrG hq
      exact hno v hv q (hG.subset hq) hjq ⟨s, hG.subset hs, hsr, hsq⟩
  refine ⟨p, hp, fun n hn r hr hrp ↦ ?_⟩
  by_contra hno
  refine hav r hr hrp (ZFSet.mem_sep.mpr ⟨hr, n, hn, fun v hv q hq hjq hs ↦ ?_⟩)
  exact hno ⟨v, hv, q, hjq, hs⟩

end Poset

/-- The relation defined by the restrictions of a code to a stage. -/
@[expose] def Row (Γ δ : ZFSet.{u}) (G : Set ZFSet.{u})
    (n v : ZFSet.{u}) : Prop :=
  ∃ q, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ restrict q δ ∈ G

/-- The part of a member of the family beyond `m` belongs to the model. -/
theorem tail_mem {N : Set ZFSet.{u}} [TransitiveModel N] {B ξ m : ZFSet.{u}} (hB : B ∈ N)
    (hξ : ξ ∈ N) (hm : m ∈ ZFSet.omega.{u}) : ∃ Z ∈ N, ∀ n v, ZFSet.pair n v ∈ Z ↔
      n ∈ ZFSet.omega.{u} ∧ v ∈ ZFSet.omega.{u} ∧ m ⊆ n ∧
        ZFSet.pair ξ (ZFSet.pair n v) ∈ B := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hmN := TransitiveModel.trans hω hm
  refine ⟨ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, z = ZFSet.pair n v ∧
    m ⊆ n ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) (ZFSet.prod ZFSet.omega ZFSet.omega),
    sep_mem' (prod_mem hω hω) ?_, fun n v ↦ ?_⟩
  · zfdef
  · refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hn, hv, h⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩, n, hn, v, hv, rfl, h⟩⟩
    rintro ⟨-, n', hn, v', hv, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    subst h1 h2
    exact ⟨hn, hv, h⟩

/-- The values at the coordinate `β` of the conditions which force a pair into the named relation
form a set of the model. -/
theorem values_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {O Pc le K β Γ ξ₀ R : ZFSet.{u}} (hO : O ∈ N) (hP : Pc ∈ N) (hle : le ∈ N) (hK : K ∈ N)
    (hβ : β ∈ N) (hΓ : Γ ∈ N) (hξ : ξ₀ ∈ N) (hR : R ∈ N) :
    ZFSet.sep (fun x ↦ ∃ ξ ∈ O, ∃ n ∈ ZFSet.omega.{u},
      ∃ v ∈ ZFSet.omega.{u}, x = ZFSet.pair ξ (ZFSet.pair n v) ∧
        ((∃ p ∈ Pc, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
          ∃ q ∈ Pc, ZFSet.pair (ZFSet.pair n v) q ∈ Γ ∧ ZFSet.pair p q ∈ le) ∨
        ¬ ∃ ζ ∈ O, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ ξ₀ ∈ R))
      (ZFSet.prod O (ZFSet.prod ZFSet.omega ZFSet.omega)) ∈ N := by
  refine sep_mem' (prod_mem hO (prod_mem omega_mem omega_mem)) ?_
  zfdef

end Codes

end TopologyByExample.Forcing.CanjarIteration
