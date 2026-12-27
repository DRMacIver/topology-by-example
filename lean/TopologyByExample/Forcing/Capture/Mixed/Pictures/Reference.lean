/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Masters.Single
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Duties

/-!
# The reference realization

In the reference extension perform a fusion meeting the dense sets
of the product and all reservation duties. The names for conditions
of the resulting series form a ground set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C D E F H I K L N Q R T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

namespace Scope

variable (S : Scope P C θ θ' K N g)

/-- The chosen series in the reference realization, and the ground
set of inner names for its members. -/
structure Reference (hg : Suits P K N g G) (X Q : ZFSet.{u}) : Prop where
  series : Series (S.pat hg) (S.labels hg) Q
  sub : Q ⊆ genericSubmodel P K G
  names_mem : X ∈ M.carrier
  spec : ∀ σ, σ ∈ X ↔ σ ∈ names P K ∧ val G σ ∈ Q
  reserved : Reserved P K N G (b3FinSubsetsIn (world hg) (S.paths hg)) Q
  full : Full (S.order hg) (genericSubmodel P K G) {x | x ∈ Q}
  product : ProductTrace (S.order hg) (S.pat hg) (genericSubmodel P K G) Q

include S

/-- Fusion at the given starting condition in the reference extension. -/
theorem reference (hg : Suits P K N g G) (hσ : σ ∈ names P K)
    (hp : val G σ ∈ (S.order hg).P) :
    ∃ X Q, S.Reference hg X Q ∧ σ ∈ X := by
  have hk := S.model hg
  have hx := S.paths_mem hg
  have hpar := parameters hk hp (value hg hσ)
  have hs := S.sound _ hg.generic
  obtain ⟨D, hd, hD⟩ := product_schedule hs (S.fixed _ hg.generic) hk hpar hx
    fun _ hb ↦ paths_of_branches hs.mem hk hb
  obtain ⟨E, he, hE⟩ := S.duties hg
  have hpool := S.inner_pool hg
  obtain ⟨Q, hQ⟩ := (hd.union he).run hpool.mem hx (ZFSet.mem_inter.mpr ⟨hp, value hg hσ⟩)
    ((mem_finSubsetsIn_iff hx).mpr ⟨ZFSet.empty_subset _, by simp⟩) (clear_empty hp)
  have hprod := hD (hQ.restrict fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  have hr := hE (hQ.restrict fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
  have hsub : Q ⊆ genericSubmodel P K G := fun _ h ↦ (ZFSet.mem_inter.mp (hQ.sub h)).2
  obtain ⟨e, hen, hev⟩ := S.evaluation hg
  let X := ZFSet.sep (fun σ ↦ ∃ p ∈ Q, ZFSet.pair σ p ∈ e) (names P K)
  have hf := S.quiet _ hg.generic
  have hn := S.outer.model.trans S.name_set
  have hx : X ∈ world hg := by
    have he' := (S.larger hg).trans hen
    have hq := hQ.mem
    refine sep_mem_of_definable ?_ (hf.sub hn)
    zfdef
  have hxc := isCountableIn_of_subset hx (hf.sub S.inner.model.elem.1)
    (fun _ h ↦ (mem_names.mp (ZFSet.sep_subset h)).1) (hf.up S.inner.model.elem.2.1)
  have hxm := hf.old _ hn X hx ZFSet.sep_subset hxc
  have hspec (σ) : σ ∈ X ↔ σ ∈ names P K ∧ val G σ ∈ Q := by
    rw [ZFSet.mem_sep]
    exact ⟨fun ⟨hσ, _, hp, hh⟩ ↦ ⟨hσ, (hev.pair.mp hh).2.symm ▸ hp⟩,
      fun ⟨hσ, hp⟩ ↦ ⟨hσ, _, hp, hev.pair.mpr ⟨hσ, rfl⟩⟩⟩
  exact ⟨_, _, ⟨hQ.series hpool, hsub, hxm, hspec, hr, hprod.full hk hpar.order hsub, hprod⟩,
    (hspec _).mpr ⟨hσ, hQ.start⟩⟩

end Scope

end TopologyByExample.Forcing.CaptureMarks
