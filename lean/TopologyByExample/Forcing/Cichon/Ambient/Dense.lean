/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Ambient.Generics
public import TopologyByExample.Forcing.Cichon.Submodel.Functor
public import TopologyByExample.Forcing.Boolean.Extension

/-!
# Invariance of forcing with ground parameters under a dense embedding

For countable transitive grounds compare the extensions obtained from the
two filters. For the full universe collapse both orders and the embedding
together, apply the result in the collapsed ground, and lift the two
forcing assertions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Reflection Filter

variable {M : CTM.{u}} {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}

/-- Ground parameters have their original values in every extension. -/
theorem CTM.forces_check_iff (M : CTM.{u}) {P : ForcingPoset M.carrier}
    (φ : ZFFormula) (hp : p ∈ P.P) (hρ : ∀ i, ρ i ∈ M.carrier) :
    Forces P φ p (check P.one ∘ ρ) ↔
      ∀ G, IsGeneric P G → p ∈ G → Realize (genericExtension M.carrier P.P G) φ ρ := by
  rw [forces_iff_forall_generic M P φ (ρ := check P.one ∘ ρ) hp
    (fun i => check_mem P.one_mem (hρ i)) (fun i => isName_check P.one_mem_P _)]
  refine forall_congr' fun G => imp_congr_right fun hg => imp_congr_right fun _ => ?_
  have he : val G ∘ check P.one ∘ ρ = ρ := funext fun i => val_check hg.one_mem _
  rw [he]

/-- Transfer at any condition over a countable transitive ground. -/
theorem CompleteEmbedding.Dense.forces_check_iff {P Q : ForcingPoset M.carrier}
    {i : CompleteEmbedding P Q} (h : i.Dense) (φ : ZFFormula)
    (hp : p ∈ P.P) (hρ : ∀ n, ρ n ∈ M.carrier) :
    Forces P φ p (check P.one ∘ ρ) ↔
      Forces Q φ (apply i.fn p) (check Q.one ∘ ρ) := by
  rw [M.forces_check_iff (P := P) φ hp hρ,
    M.forces_check_iff (P := Q) φ (i.apply_mem_P hp) hρ]
  constructor
  · intro hf H hH he
    rw [← h.extension_preimage hH]
    exact hf _ (i.preimage_isGeneric hH) ⟨hp, he⟩
  · intro hf G hG he
    rw [← h.extension_push hG]
    exact hf _ (h.push_isGeneric hG) ⟨p, he, .refl (i.apply_mem_P hp)⟩

variable {P Q : ForcingPoset (Set.univ : Set ZFSet.{u})} {i : CompleteEmbedding P Q}

/-- A visible dense map remains dense after collapse. -/
theorem Reflection.Copy.arrow_dense {s : Hull.{u}} (a : Copy s P) (b : Copy s Q)
    (hi : i.fn ∈ s.carrier) (hd : i.Dense) : (a.arrow b i hi).Dense := by
  intro q hq
  obtain ⟨x, hx, hxQ, rfl⟩ := b.lift hq
  obtain ⟨p, hp, he⟩ := hd x hxQ
  have hw : ∃ y ∈ s.carrier, y ∈ P.P ∧ ∃ z ∈ Q.P, ZFSet.pair y z ∈ i.fn ∧ Q.Le z x :=
    s.witness ((PureDelta0.mem 0 1).and (.bex 2
      ((PureDelta0.pair_mem 1 0 4).and (.pair_mem 0 6 5))))
      (envCons P.P (envCons Q.P (envCons i.fn (envCons Q.le fun _ => x))))
      (by rintro (_ | _ | _ | _ | _) <;>
        [exact a.carrier; exact b.carrier; exact hi; exact b.order; exact hx])
      ⟨p, hp, _, i.apply_mem_P hp, i.graph_pair hp, he⟩
  obtain ⟨y, hy, hyP, z, _, hpair, hle⟩ := hw
  refine ⟨s.π y, (a.mem_iff hy).mpr hyP, ?_⟩
  rw [a.arrow_apply b i hi hy hyP, b.le_iff (Arrow.visible_apply hi i.isFunc hy hyP) hx,
    apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpair]
  exact hle

/-- Transfer at any condition in the full set universe. -/
theorem CompleteEmbedding.Dense.ambient_iff (h : i.Dense) (φ : ZFFormula)
    (hp : p ∈ P.P) (ρ : ℕ → ZFSet.{u}) :
    Forces P φ p (check P.one ∘ ρ) ↔
      Forces Q φ (apply i.fn p) (check Q.one ∘ ρ) := by
  obtain ⟨s, ⟨a⟩, ⟨b⟩, hi, _, _, _, hs, hρ⟩ := ((eventually_copy P).and
    ((eventually_copy Q).and ((eventually_mem i.fn).and (eventually_order_data P p ρ)))).exists
  have he := (a.arrow_dense b hi h).forces_check_iff (M := s.model) φ
    ((a.mem_iff hs).mpr hp) (ρ := s.π ∘ ρ) (fun n => s.mem_model (hρ n))
  rw [a.arrow_apply b i hi hs hp] at he
  exact (a.restrict.forces_check_iff a.carrier a.order a.one φ hs hρ).symm.trans
    (he.trans (b.restrict.forces_check_iff b.carrier b.order b.one φ
      (Arrow.visible_apply hi i.isFunc hs hp) hρ))

/-- The same ground statement is forced by the two weakest conditions. -/
theorem CompleteEmbedding.Dense.ambient_top_iff (h : i.Dense) (φ : ZFFormula)
    (ρ : ℕ → ZFSet.{u}) :
    Forces P φ P.one (check P.one ∘ ρ) ↔ Forces Q φ Q.one (check Q.one ∘ ρ) := by
  simpa only [i.map_one] using h.ambient_iff φ P.one_mem_P ρ

end TopologyByExample.Forcing
