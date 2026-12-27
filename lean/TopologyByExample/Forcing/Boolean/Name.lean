/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Names
public import TopologyByExample.Forcing.Boolean.Equality

/-!
# Names over a forcing poset

A `P.Name` packages the two invariants of a ground name. Evaluation takes a
generic for that very poset. Constructors, transport along complete embeddings,
and finite lists of parameters preserve the invariants by construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R : ForcingPoset M}
  {G : Set ZFSet.{u}} {x : ZFSet.{u}}

/-- A set-coded name in the ground model for the specified poset. -/
@[ext]
structure Name (P : ForcingPoset M) where
  /-- The original set used by the forcing relation. -/
  code : ZFSet.{u}
  /-- The code is in the ground model. -/
  mem : code ∈ M
  /-- The code only uses conditions of this poset. -/
  isName : IsName P.P code

/-- The canonical name for a ground set. -/
def checkName (P : ForcingPoset M) (hx : x ∈ M) : P.Name :=
  ⟨check P.one x, check_mem P.one_mem hx, isName_check P.one_mem_P x⟩

/-- The canonical name for the generic filter. -/
def genericName (P : ForcingPoset M) : P.Name :=
  ⟨gDot P.P P.one, gDot_mem P, isName_gDot P.one_mem_P⟩

namespace Name

/-- Interpret a name in a generic extension. -/
def eval (τ : P.Name) (_ : IsGeneric P G) : ZFSet.{u} := val G τ.code

theorem eval_mem (τ : P.Name) (hg : IsGeneric P G) :
    τ.eval hg ∈ genericExtension M P.P G :=
  ⟨τ.code, τ.mem, τ.isName, rfl⟩

theorem mem_extension_iff (hg : IsGeneric P G) :
    x ∈ genericExtension M P.P G ↔ ∃ τ : P.Name, τ.eval hg = x :=
  ⟨fun ⟨t, ht, hn, he⟩ ↦ ⟨⟨t, ht, hn⟩, he⟩, fun ⟨τ, he⟩ ↦ he ▸ τ.eval_mem hg⟩

@[simp]
theorem eval_checkName (hx : x ∈ M) (hg : IsGeneric P G) :
    (P.checkName hx).eval hg = x :=
  val_check hg.one_mem x

@[simp]
theorem eval_genericName (hg : IsGeneric P G) : P.genericName.eval hg = genericSet P G :=
  val_gDot hg.toIsFilter

/-- Transport a name to a larger forcing. -/
def map (τ : P.Name) (i : CompleteEmbedding P Q) : Q.Name :=
  ⟨i.mapName τ.code, i.mapName_mem τ.mem, i.isName_mapName τ.isName⟩

@[simp]
theorem eval_map (τ : P.Name) (i : CompleteEmbedding P Q) (hg : IsGeneric Q G) :
    (τ.map i).eval hg = τ.eval (i.preimage_isGeneric hg) :=
  i.val_mapName τ.isName

@[simp]
theorem map_id (τ : P.Name) : τ.map (.id P) = τ :=
  Name.ext (CompleteEmbedding.mapName_id τ.isName)

theorem map_comp (τ : P.Name) (i : CompleteEmbedding P Q) (j : CompleteEmbedding Q R) :
    τ.map (j.comp i) = (τ.map i).map j :=
  Name.ext (i.mapName_comp j τ.code)

/-- An ordered pair of names. -/
def pair (σ τ : P.Name) : P.Name :=
  ⟨opairName P.one σ.code τ.code, opairName_mem P.one_mem σ.mem τ.mem,
    isName_opairName P.one_mem_P σ.isName τ.isName⟩

@[simp]
theorem eval_pair (σ τ : P.Name) (hg : IsGeneric P G) :
    (σ.pair τ).eval hg = ZFSet.pair (σ.eval hg) (τ.eval hg) :=
  val_opairName hg.one_mem

/-- A name for the union of the members of a named set. -/
def sUnion (τ : P.Name) : P.Name :=
  ⟨unionName P τ.code, unionName_mem P τ.mem, isName_unionName P τ.isName⟩

@[simp]
theorem eval_sUnion (τ : P.Name) (hg : IsGeneric P G) :
    τ.sUnion.eval hg = ZFSet.sUnion (τ.eval hg) :=
  val_unionName hg.toIsFilter

/-- Extend a name environment at index zero. -/
def cons (τ : P.Name) (ρ : ℕ → P.Name) : ℕ → P.Name
  | 0 => τ
  | n + 1 => ρ n

theorem eval_cons (τ : P.Name) (ρ : ℕ → P.Name) (hg : IsGeneric P G) :
    (fun n ↦ (τ.cons ρ n).eval hg) = envCons (τ.eval hg) fun n ↦ (ρ n).eval hg := by
  funext n
  cases n <;> rfl

/-- A finite parameter list, padded with the canonical name for the empty set. -/
def env (l : List P.Name) : ℕ → P.Name :=
  fun n ↦ l.getD n (P.checkName (empty_mem M))

theorem eval_env (l : List P.Name) (hg : IsGeneric P G) :
    (fun n ↦ (env l n).eval hg) = envOfList (l.map fun τ ↦ τ.eval hg) := by
  funext n
  simp only [env, envOfList, List.getD_eq_getElem?_getD, List.getElem?_map]
  cases l[n]? <;> simp

end Name

end TopologyByExample.Forcing.ForcingPoset
