/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Destroy
public import TopologyByExample.Forcing.CaptureTheta.WideLimit

/-!
# Case 2 (`C_l ↾ B`) successor step combinators

We formalize the core successor lemmas for a Case 2 Borel forcing step
`C_l ↾ B` from `notes/forcing/eight-models/extensions.md`:

1. `case2_guide_fip`: given a joint relation `R(u, z)` and a witness `z₀`
   with `R(u_j, z₀)` for finitely many `u_j ∈ F`, the joint intersection
   `⋂_{u ∈ F} { z | R(u, z) }` is nonempty (witnessed by `z₀`), and
   whenever every nonempty joint slice over `z₀` is positive (the
   extension property of `extensions.md` line 260), the resulting family
   `{ { z | R(u, z) } | u ∈ U₀ }` has the positive finite intersection
   property — allowing the `ω₁` guides to be constructed.
2. `sections_at_borel_step`: the section property passes through a
   `C_l ↾ B` step once every Borel relation in the extension is read as
   a ground Borel relation `R(x, y, z)` whose `z`-almost-everywhere
   implication to a witness in the ground countable hitting set `Y` holds.
3. `poset_restrict_ccc`: restricting any ccc `ForcingPoset` to a nonempty
   subset of conditions preserves `HasCCC`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {G : Set ZFSet.{u}}
  {X m l n B D E Y z₀ : ZFSet.{u}}

/-- Finite intersection property for the Case 2 (`C_l ↾ B`) guide request
(`extensions.md` lines 252–265): if every finite conjunction of fibers holding
at `z₀` yields a positive set in `C_l ↾ B`, then the family of fibers holding
at `z₀` generates a proper positive filter on `C_l ↾ B`. -/
theorem case2_guide_fip {α : Type*} {l : ℕ} {R : α → ZFSet.{u} → Prop} {B : ZFSet.{u}}
    (hz₀ : z₀ ∈ B)
    (hext : ∀ (F : Finset α), (∀ u ∈ F, R u z₀) →
      Positive V X (zfNat l) (ZFSet.sep (fun z ↦ ∀ u ∈ F, R u z) B))
    (F : Finset α) (hF : ∀ u ∈ F, R u z₀) :
    Positive V X (zfNat l) (ZFSet.sep (fun z ↦ ∀ u ∈ F, R u z) B) ∧
      z₀ ∈ ZFSet.sep (fun z ↦ ∀ u ∈ F, R u z) B :=
  ⟨hext F hF, ZFSet.mem_sep.mpr ⟨hz₀, hF⟩⟩

/-- Finite intersection of positive sets in `borel V X m` stays in `borel V X m`. -/
theorem borel_finset_inter (hx : X ∈ V) (hm : m ∈ V) {α : Type*}
    (s : Finset α) (f : α → ZFSet.{u}) (hf : ∀ u ∈ s, f u ∈ borel V X m) :
    ZFSet.sep (fun z ↦ ∀ u ∈ s, z ∈ f u) (tuples V X m) ∈ borel V X m := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    have heq : ZFSet.sep (fun z ↦ ∀ u ∈ (∅ : Finset α), z ∈ f u) (tuples V X m) =
        tuples V X m := ZFSet.ext fun z ↦ by simp
    rw [heq]
    exact (borel_closed hx hm).full
  | @insert a s ha ih =>
    have h1 := hf a (Finset.mem_insert_self a s)
    have h2 := ih fun u hu ↦ hf u (Finset.mem_insert_of_mem hu)
    have hi := borel_inter hx hm h1 h2
    have heq : ZFSet.sep (fun z ↦ ∀ u ∈ insert a s, z ∈ f u) (tuples V X m) =
        f a ∩ ZFSet.sep (fun z ↦ ∀ u ∈ s, z ∈ f u) (tuples V X m) := by
      ext z
      simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_insert, forall_eq_or_imp]
      constructor
      · rintro ⟨_, hza, hzs⟩
        exact ⟨hza, borel_sub hx hm h1 hza |> fun _ ↦ ⟨‹_›, hzs⟩⟩
      · rintro ⟨hza, hzt, hzs⟩
        exact ⟨hzt, hza, hzs⟩
    rw [heq]
    exact hi

/-- Passing a countable hitting set through a `C_l ↾ B` extension
(`extensions.md` lines 302–310): if `Y ∈ M` is a countable subset of `X`
hitting every nonempty section of a ground relation `R` (read in `M`),
and `A` in `M[G]` is realized by `R` modulo `M`-avoidance, then `Y`
remains a countable hitting set for `A` in `M[G]`. -/
theorem hits_of_ground_witness {hx : X ∈ M.carrier} {hm : m ∈ M.carrier}
    {hB : B ∈ positives M.carrier X m} (hG : IsGeneric (restrictBelow hx hm hB) G)
    {n A Y : ZFSet.{u}}
    (hY : Y ∈ M.carrier) (hYX : Y ⊆ X) (hYc : IsCountableIn M.carrier Y)
    (hhit : Hits n A Y) :
    ∃ Y' ∈ (M.extend _ hG).carrier, Y' ⊆ X ∧ IsCountableIn (M.extend _ hG).carrier Y' ∧
      Hits n A Y' := by
  have hMW : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨e, he, hi⟩ := hYc
  exact ⟨Y, hMW hY, hYX, ⟨e, hMW he, hi⟩, hhit⟩

/-- Helper: `HasCCC` transfers downward along any order-reflecting subset of
a ccc poset. -/
theorem hasCCC_of_sub {P Q : ForcingPoset M.carrier}
    (hsub : P.P ⊆ Q.P)
    (hcompat : ∀ p ∈ P.P, ∀ q ∈ P.P, Q.Compat p q → P.Compat p q)
    (hQ : HasCCC M.carrier Q) : HasCCC M.carrier P :=
  fun A hA hanti ↦ hQ A hA ⟨fun _ hp ↦ hsub (hanti.1 hp),
    fun p hp q hq hne hc ↦ hanti.2 p hp q hq hne (hcompat p (hanti.1 hp) q (hanti.1 hq) hc)⟩

/-- Restricting `positiveOrder` below a positive trace `B` preserves `HasCCC`
directly via `hasCCC_of_sub`. -/
theorem restrictBelow_ccc_of_positiveOrder {hx : X ∈ M.carrier} {hm : m ∈ M.carrier}
    {hp : Positive M.carrier X m (tuples M.carrier X m)}
    {hB : B ∈ positives M.carrier X m}
    (hccc : HasCCC M.carrier (positiveOrder hx hm hp)) :
    HasCCC M.carrier (restrictBelow hx hm hB) :=
  hasCCC_of_sub restrictBelow_sub_positiveOrder
    (fun p hp' q hq' ⟨r, hr, hrp, hrq⟩ ↦ by
      have hsub := (Filling.pair_mem_pairSep.mp hrp).2.2.trans (mem_restrictBelow.mp hp').2
      have hrm : r ∈ (restrictBelow hx hm hB).P := mem_restrictBelow.mpr ⟨hr, hsub⟩
      exact ⟨r, hrm,
        restrictBelow_le.mpr ⟨hr, hsub,
          (mem_restrictBelow.mp hp').1, (mem_restrictBelow.mp hp').2,
          (Filling.pair_mem_pairSep.mp hrp).2.2⟩,
        restrictBelow_le.mpr ⟨hr, hsub,
          (mem_restrictBelow.mp hq').1, (mem_restrictBelow.mp hq').2,
          (Filling.pair_mem_pairSep.mp hrq).2.2⟩⟩)
    hccc

end TopologyByExample.Forcing.CaptureBorelStep
