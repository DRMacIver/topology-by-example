/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Kolmogorov
public import TopologyByExample.Forcing.Internal.Regularity

/-!
# Normality and perfect normality on the Kolmogorov quotient

Use complements of open sets to transfer closed sets and their Gδ
representations. Perfect normality turns the quotient into a T₁ space
because points of a singleton closure are indistinguishable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal.Space

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] (S : Space M)
  {x y U V A B C : ZFSet.{u}}

namespace Kolmogorov

/-- Subsets corresponding under the quotient map. -/
def Correspond (A B : ZFSet.{u}) := ∀ x ∈ S.carrier, x ∈ A ↔ proj S x ∈ B

theorem open_correspond (hu : U ∈ S.opens) : Correspond S U (send S U) :=
  fun _ hx ↦ (proj_mem S hu hx).symm

theorem compl_correspond (h : Correspond S A B) :
    Correspond S (S.carrier \ A) ((space S).carrier \ B) := by
  intro x hx
  rw [ZFSet.mem_sdiff, ZFSet.mem_sdiff, and_iff_right hx,
    and_iff_right (show proj S x ∈ (space S).carrier from maps S hx), h x hx]

theorem closed_tests {P Q : ZFSet.{u} → Prop}
    (test : ∀ A ∈ powersetIn M S.carrier, ∀ B ∈ powersetIn M (space S).carrier,
      Correspond S A B → (Q B ↔ P A)) :
    (∀ B ∈ powersetIn M (space S).carrier, (space S).carrier \ B ∈ (space S).opens → Q B) ↔
      ∀ A ∈ powersetIn M S.carrier, S.carrier \ A ∈ S.opens → P A := by
  constructor
  · intro h A ha hc
    let W := (space S).openPart (isOpen S hc)
    have he : Correspond S A Wᶜ.val := by
      have he := compl_correspond S (open_correspond S hc)
      intro x hx
      have k := he x hx
      rw [ZFSet.mem_sdiff, and_iff_right hx, ZFSet.mem_sdiff, and_iff_right hx, not_not] at k
      exact k
    exact (test _ ha _ Wᶜ.mem_power he).mp
      (h _ Wᶜ.mem_power (open_compl_closed (isOpen S hc)))
  · intro h B hb hc
    obtain ⟨U, hu, he⟩ := (mem_opens S).mp hc
    let W := S.openPart hu
    have ht : Correspond S Wᶜ.val B := by
      have h' := open_correspond S hu
      rw [← he] at h'
      intro x hx
      have h := h' x hx
      have him : proj S x ∈ (space S).carrier := maps S hx
      rw [ZFSet.mem_sdiff, and_iff_right him] at h
      exact ZFSet.mem_sdiff.trans ((and_iff_right hx).trans ((not_congr h).trans not_not))
    exact (test _ Wᶜ.mem_power _ hb ht).mpr (h _ Wᶜ.mem_power (open_compl_closed hu))

theorem subset {D : ZFSet.{u}} (ha : A ⊆ S.carrier) (hb : B ⊆ (space S).carrier)
    (h : Correspond S A B) (k : Correspond S C D) : B ⊆ D ↔ A ⊆ C := by
  refine ⟨fun hs x hx ↦ (k _ (ha hx)).mpr (hs ((h _ (ha hx)).mp hx)), fun hs y hy ↦ ?_⟩
  obtain ⟨x, hx, rfl⟩ := (mem_carrier S).mp (hb hy)
  exact (k _ hx).mp (hs ((h _ hx).mpr hy))

theorem disjoint {D : ZFSet.{u}} (ha : A ⊆ S.carrier) (hb : B ⊆ (space S).carrier)
    (h : Correspond S A B) (k : Correspond S C D) :
    (∀ y ∈ B, y ∉ D) ↔ ∀ x ∈ A, x ∉ C := by
  refine ⟨fun hs x hx hy ↦ hs _ ((h _ (ha hx)).mp hx) ((k _ (ha hx)).mp hy),
    fun hs y hy hz ↦ ?_⟩
  obtain ⟨x, hx, rfl⟩ := (mem_carrier S).mp (hb hy)
  exact hs _ ((h _ hx).mpr hy) ((k _ hx).mpr hz)

theorem separates {D : ZFSet.{u}} (ha : A ⊆ S.carrier) (hb : B ⊆ (space S).carrier)
    (hc : C ⊆ S.carrier) (hd : D ⊆ (space S).carrier)
    (h : Correspond S A B) (k : Correspond S C D) :
    Separates (space S).opens B D ↔ Separates S.opens A C := by
  refine (openLabels S).exists_image.trans <| exists_congr fun U ↦ and_congr_right fun hu ↦
    (openLabels S).exists_image.trans <| exists_congr fun V ↦ and_congr_right fun hv ↦ ?_
  have p := open_correspond S hu
  have q := open_correspond S hv
  exact and_congr (subset S ha hb h p) (and_congr (subset S hc hd k q)
    (disjoint S (S.topology.subset hu) (send_subset S hu) p q))

theorem normal : Normal M (space S).carrier (space S).opens ↔ Normal M S.carrier S.opens := by
  have test (T : Space M) : Normal M T.carrier T.opens ↔
      ∀ A ∈ powersetIn M T.carrier, T.carrier \ A ∈ T.opens →
        ∀ B ∈ powersetIn M T.carrier, T.carrier \ B ∈ T.opens →
          (∀ x ∈ A, x ∉ B) → Separates T.opens A B :=
    ⟨fun h A ha hA B hb hB ↦ h A ha B hb hA hB, fun h A ha B hb hA ↦ h A ha hA B hb⟩
  rw [test (space S), test S]
  refine closed_tests S fun A ha B hb h ↦ closed_tests S fun C hc D hd k ↦ ?_
  have sa := ((mem_powersetIn S.carrier_mem).mp ha).2
  have sb := ((mem_powersetIn (space S).carrier_mem).mp hb).2
  exact imp_congr (disjoint S sa sb h k) (separates S sa sb
    ((mem_powersetIn S.carrier_mem).mp hc).2 ((mem_powersetIn (space S).carrier_mem).mp hd).2 h k)

theorem gDelta (h : Correspond S A B) :
    GDelta M (space S).carrier (space S).opens B ↔ GDelta M S.carrier S.opens A := by
  refine (openLabels S).exists_power.trans <| exists_congr fun F ↦ and_congr_right fun hf ↦
    and_congr ((openLabels S).countable_part hf) ?_
  have hs := (openLabels S).sub hf
  have eq {x} (hx : x ∈ S.carrier) :
      (proj S x ∈ B ↔ ∀ V ∈ (openLabels S).image F, proj S x ∈ V) ↔
        (x ∈ A ↔ ∀ U ∈ F, x ∈ U) :=
    iff_congr (h x hx).symm ((openLabels S).forall_image.trans
      (forall₂_congr fun _ hu ↦ proj_mem S (hs hu) hx))
  refine ⟨fun k x hx ↦ (eq hx).mp (k _ (maps S hx)), fun k y hy ↦ ?_⟩
  obtain ⟨x, hx, rfl⟩ := (mem_carrier S).mp hy
  exact (eq hx).mpr (k x hx)

theorem perfectlyNormal :
    PerfectlyNormal M (space S).carrier (space S).opens ↔ PerfectlyNormal M S.carrier S.opens :=
  and_congr (normal S) (closed_tests S fun _ _ _ _ h ↦ gDelta S h)

theorem t1 (hp : PerfectlyNormal M S.carrier S.opens) :
    T1 (space S).carrier (space S).opens := by
  intro A ha B hb hn
  obtain ⟨x, hx, rfl⟩ := (mem_carrier S).mp ha
  obtain ⟨y, hy, rfl⟩ := (mem_carrier S).mp hb
  by_contra! h
  have hxy : ∀ U ∈ S.opens, x ∈ U → y ∈ U := fun _ hu hxU ↦
    (proj_mem S hu hy).mp (h _ (isOpen S hu) (send_mem S hxU))
  have hcl : x ∈ (S.one hy).closure.val := (S.one hy).mem_closure_val.mpr
    ⟨hx, fun _ hu hxU ↦ ⟨y, mem_one hy, hxy _ hu hxU⟩⟩
  exact hn ((proj_eq S hx).mpr fun _ hu ↦
    ⟨hxy _ hu, fun hyU ↦ hp.closure_singleton hy hu hyU hcl⟩)

end Kolmogorov

end TopologyByExample.Forcing.Internal.Space
