/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pairing.Action

/-!
# The chain condition at the proper cuts

Take a name for the entire indexed antichain as a common ground
parameter. Its value is fixed by the lifted isomorphism and the two
distinguished indices are matched. The alignment theorem at this
cut makes their values compatible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

variable {Λ : Layout M} {κ : ZFSet.{u}}

/-- The entries of a sequence of pairwise incompatible conditions. -/
def Separated (B L κ f : ZFSet.{u}) :=
  (∀ ξ ∈ κ, apply f ξ ∈ B) ∧
    ∀ ξ ∈ κ, ∀ η ∈ κ, ξ ∈ η → ¬CaptureNoNew.Compatible B L (apply f ξ) (apply f η)

/-- To verify the chain condition it suffices to rule out such sequences. -/
theorem chain (P : ForcingPoset V) (he : aleph2In V = κ)
    (hh : ∀ f ∈ V, Separated P.P P.le κ f → False) : HasKappaCC V P κ := by
  subst κ
  intro A ha ht
  by_contra hn
  obtain ⟨f, hf, hu⟩ :=
    hasInjectionIn_of_not_exists_lt_card aleph2In_mem isCardinalIn_aleph2In ha hn
  refine hh f hf ⟨fun _ h ↦ ht.1 (apply_mem_codomain hu.1 h), ?_⟩
  intro i hi j hj hij
  exact ht.2 _ (apply_mem_codomain hu.1 hi) _ (apply_mem_codomain hu.1 hj)
    (fun h ↦ ZFSet.mem_irrefl j (hu.apply_inj hi hj h ▸ hij))

/-- The action on an indexed sequence with a common name. -/
theorem Setup.row (s₀ : Setup Λ X) {ha : a ∈ Λ.δ} (hg : IsGeneric (Λ.hor ha) G)
    (hu : s₀.Common a) (ht : IsName (Λ.hor ha).P τ)
    (h₁ : τ ∈ s₀.K) (h₂ : τ ∈ s₀.N)
    (hf : F ∈ s₀.K) (hf' : F ∈ s₀.N)
    (hv : ∀ i ∈ aleph2In M.carrier, apply F i = check ∅ i) :
    apply (val G τ) s₀.i ∈ Λ.view hg s₀.K ∧
      apply (s₀.image hg) (apply (val G τ) s₀.i) = apply (val G τ) s₀.j := by
  have H₀ := s₀.pair
  have hm : val G τ ∈ Λ.view hg s₀.K :=
    (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, h₁, ht, rfl⟩
  have hi := s₀.base.sub hg H₀.iso.model₁ s₀.sub hu.left H₀.left
  have h := s₀.iso hg hu
  refine ⟨model_apply h.model₁ hm hi, ?_⟩
  have he := s₀.eval hg hu (hv _ H₀.first ▸ model_apply H₀.iso.model₁ hf H₀.left)
    (isName_check (Λ.empty hg |> hg.subset) s₀.i)
  have hc := map_apply H₀.iso hf H₀.left
  rw [H₀.fixed _ hf hf', H₀.map, hv _ H₀.first, hv _ H₀.second] at hc
  rw [hc, val_check (Λ.empty hg), val_check (Λ.empty hg)] at he
  rw [map_apply h hm hi, s₀.eval hg hu h₁ ht, H₀.fixed _ h₁ h₂, he]

/-- The second uncountable chain condition at a proper cut. -/
theorem proper (hx : Λ.Context X) (hc : CHIn M.carrier)
    (hκ : aleph2In M.carrier ∈ Λ.δ) (hd : Small Λ) (hc' : Compatible Λ X)
    {ha : a ∈ Λ.δ} (hu : a ∈ aleph2In M.carrier) (hg : IsGeneric (Λ.hor ha) G) :
    HasKappaCC (Λ.world hg).carrier (Λ.order hg) (aleph2In M.carrier) := by
  apply chain _ (ccc_aleph2In_eq M _ (hx.ccc ha) hg)
  rintro _ ⟨τ, ht, hn, rfl⟩ hsep
  have hm := aleph2In_mem (M := M.carrier)
  obtain ⟨F, hf, hv⟩ := choose_table hm (definable2_check (empty_mem _)) fun i hi ↦
    ⟨_, check_mem (empty_mem _) (trans hm hi), rfl⟩
  obtain ⟨s₀, hk, hn'⟩ := setup hx hc hκ hd (triple_mem (trans hm hu) ht hf)
  obtain ⟨ha', ht', hf'⟩ := model_record_triple s₀.pair.iso.model₁ hk
  obtain ⟨ha'', ht'', hf''⟩ := model_record_triple s₀.pair.iso.model₂ hn'
  have hcom : s₀.Common a := ⟨hu, ha', ha''⟩
  obtain ⟨hp, he⟩ := s₀.row hg hcom hn ht' ht'' hf' hf'' hv
  have h := hc' s₀ _ ha hcom G hg _ (hsep.1 _ s₀.pair.first) hp
  rw [he] at h
  exact hsep.2 _ s₀.pair.first _ s₀.pair.second s₀.pair.lt h
where
  model_record_triple {θ K x y z} (hm : Model M.carrier θ K)
      (h : triple x y z ∈ K) : x ∈ K ∧ y ∈ K ∧ z ∈ K :=
    ⟨(hm.unpair h).1, hm.unpair (hm.unpair h).2⟩

end TopologyByExample.Forcing.CapturePairing
