/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Rank.Pull
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Section

/-!
# Disjoint tests after one factor of a product

Fix a generic for one factor. The portions of an internal sequence form
an internal sequence over the other factor. Hence a chain condition on
traces in the corresponding extensions bounds the indices at which the
possible witnesses form a positive set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CaptureRank CaptureStart

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
  {A T X m l μ f : ZFSet.{u}}

/-- Fixing the second generic preserves internal indexing of a family of open tables. -/
theorem portions (P : ForcingPoset M.carrier) (hh : IsGeneric Q H) (ha : A ∈ M.carrier)
    (ht : T ∈ M.carrier) (hf : f ∈ M.carrier) :
    ∃ g ∈ (M.extend _ hh).carrier, ∀ a ∈ A, apply g a = portion P H T (apply f a) := by
  let N := M.extend _ hh
  have hv : M.carrier ⊆ N.carrier := subset_genericExtension _ hh.one_mem
  have hh' : genericSet Q H ∈ N.carrier := genericSet_mem_genericExtension _ hh.toIsFilter
  have hp := hv P.P_mem
  have ht' := hv ht
  have hf' := hv hf
  have hd : Definable2 N.carrier fun a z ↦ ∃ p ∈ P.P, ∃ t ∈ T, z = ZFSet.pair p t ∧
      ∃ w ∈ genericSet Q H, At (apply f a) (ZFSet.pair p w) t := by
    zfdef [def_app, app_mem, def_at]
  obtain ⟨g, hg, -, he⟩ := collect_sets (hv ha) (prod_mem hp ht') hd
  refine ⟨_, hg, fun a h ↦ ?_⟩
  ext z
  rw [he a h, portion, ZFSet.mem_pairSep]
  simp only [mem_genericSet hh.subset]
  exact and_iff_right_of_imp fun ⟨p, hp, t, ht, he, _⟩ ↦
    ZFSet.mem_prod.mpr ⟨p, hp, t, ht, he⟩

/-- For disjoint Borel tests on a product, the possible witnesses over a fixed second
generic are eventually thin after each substitution. All chain conditions are
required only after that generic. -/
theorem possible_disjoint_portions {a : ZFSet.{u} → ZFSet.{u}} (hh : IsGeneric Q H)
    (hs : FixedCounts M.carrier (M.extend _ hh).carrier)
    (hc : HasCCC (M.extend _ hh).carrier (P.lift hs.sub))
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hl : l ∈ ZFSet.omega)
    (hμ : Map (M.extend _ hh).carrier X m l μ)
    (hd : Definable2 M.carrier fun α E ↦ E = a α)
    (he : ∀ α ∈ aleph1In M.carrier, Borel (prodPoset P Q) X m (a α))
    (ht : ∀ G, ∀ hg : IsGeneric (P.lift hs.sub :
      ForcingPoset (M.extend _ hh).carrier) G, TraceCCC ((M.extend _ hh).extend _ hg).carrier X)
    (hj : ∀ G, IsGeneric (prodPoset P Q) G → ∀ α ∈ aleph1In M.carrier,
      ∀ β ∈ aleph1In M.carrier, ∀ t ∈ tuples M.carrier X m,
      Happens (a α) G t → Happens (a β) G t → α = β) :
    EventuallyThin (M.extend _ hh).carrier X l fun α t ↦
      ∃ p ∈ P.P, At (portion P H (tuples M.carrier X m) (a α)) p (apply μ t) := by
  have hmv := trans (omega_mem (M := M.carrier)) hm
  have hT := tuples_mem _ hx _ hmv
  have hv := prod_mem (prodPoset P Q).P_mem hT
  obtain ⟨f, hf, -, heq⟩ := exists_selector_of_definable aleph1In_mem (powersetIn_mem hv) hd
    fun _ hα ↦ ⟨_, (mem_powersetIn hv).mpr ⟨(he _ hα).mem, (he _ hα).sub⟩, rfl⟩
  obtain ⟨g, hg, h⟩ := portions P hh aleph1In_mem hT hf
  have hb (α) (hα : α ∈ aleph1In (M.extend _ hh).carrier) :
      Borel (P.lift hs.sub) X m (apply g α) := by
    rw [hs.aleph1] at hα
    rw [h _ hα, heq _ hα, Borel, tuples_ext hs.sub hx hm, cylinders_ext hs.sub hx hm]
    exact portion_named hh (cylinders_basis hx hmv) (he _ hα)
  obtain ⟨β, hβ, hthin⟩ := hμ.thin (hs.sub hx) hm hl hc ht
    (a := apply g) (by zfdef [def_app, app_mem]) (fun _ h ↦ apply_mem hg h) hb (by
      intro G hg α hα β hβ x htx
      rw [hs.aleph1] at hα hβ
      rw [tuples_ext hs.sub hx hm] at htx
      rw [h _ hα, h _ hβ, heq _ hα, heq _ hβ, happens_portion (IsGeneric.of_lift hg).toIsFilter htx,
        happens_portion (IsGeneric.of_lift hg).toIsFilter htx]
      exact hj _ (swap_joint hh hg) _ hα _ hβ _ htx)
  refine ⟨_, hβ, fun α hα hle ↦ ?_⟩
  have ha := hthin _ hα hle
  rw [hs.aleph1] at hα
  simp only [h _ hα, heq _ hα] at ha
  exact ha

end TopologyByExample.Forcing.CaptureLocate
