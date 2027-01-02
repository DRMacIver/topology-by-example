/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.Double
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The two copies of a finite set and the system on their union

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel CccPrecaliber PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T R p q h E F a b x y : ZFSet.{u}} {j : ℕ}

/-- The union with the pointwise image. -/
noncomputable def dup (h E : ZFSet.{u}) : ZFSet.{u} :=
  E ∪ ZFSet.range (fun x : {x // x ∈ E} ↦ apply h x.val)

theorem mem_dup : x ∈ dup h E ↔ x ∈ E ∨ ∃ y ∈ E, apply h y = x := by
  rw [dup, ZFSet.mem_union, ZFSet.mem_range]
  exact or_congr_right ⟨fun ⟨y, he⟩ ↦ ⟨y.val, y.property, he⟩, fun ⟨y, hy, he⟩ ↦ ⟨⟨y, hy⟩, he⟩⟩

theorem dup_sub (h E : ZFSet.{u}) : E ⊆ dup h E := fun _ hx ↦ mem_dup.mpr (.inl hx)

theorem dup_image (h : ZFSet.{u}) (hx : x ∈ E) : apply h x ∈ dup h E :=
  mem_dup.mpr (.inr ⟨_, hx, rfl⟩)

theorem dup_mono (h : ZFSet.{u}) (hEF : E ⊆ F) : dup h E ⊆ dup h F := by
  intro x hx
  rcases mem_dup.mp hx with hx | ⟨y, hy, rfl⟩
  · exact dup_sub h _ (hEF hx)
  · exact dup_image h (hEF hy)

theorem finite_dup (h : ZFSet.{u}) (hf : {x | x ∈ E}.Finite) : {x | x ∈ dup h E}.Finite :=
  (hf.union (hf.image (apply h))).subset fun _ hx ↦ mem_dup.mp hx

namespace Mirrors

variable (ht : IsThinTree V T R) (hp : IsSys T R p) (m : Mirrors T R p h)

include m in
theorem sub (hE : E ⊆ T) (hd : ∀ x ∈ E, InDom p x) : dup h E ⊆ T := by
  intro x hx
  rcases mem_dup.mp hx with hx | ⟨y, hy, rfl⟩
  · exact hE hx
  · exact m.mem (hd _ hy)

include ht hp m

theorem fix {x y : ZFSet.{u}} (hx : InDom p x) (hy : InDom p y) (he : apply h y = x) : y = x := by
  obtain ⟨_, _, _, hn, hxe⟩ := id hx
  have hxx := ht.refl x (hp.sub hn hxe)
  exact (m.cross hx hy (.inl (by rw [he]; exact hxx))).symm.trans he

theorem orig (hE : ∀ x ∈ E, InDom p x) (hx : InDom p x) : x ∈ dup h E ↔ x ∈ E := by
  refine ⟨fun ha ↦ ?_, fun ha ↦ dup_sub h E ha⟩
  rcases mem_dup.mp ha with ha | ⟨y, hy, he⟩
  · exact ha
  · exact m.fix ht hp hx (hE _ hy) he ▸ hy

theorem copy (hE : ∀ x ∈ E, InDom p x) (hx : InDom p x) : apply h x ∈ dup h E ↔ x ∈ E := by
  refine ⟨fun ha ↦ ?_, dup_image h⟩
  rcases mem_dup.mp ha with ha | ⟨y, hy, he⟩
  · exact (m.fix ht hp (hE _ ha) hx rfl).symm ▸ ha
  · exact m.inj (hE _ hy) hx he ▸ hy

theorem above (hn : Nd p j E a) {k : ℕ} (hn' : Nd p k F b) (ha : Above E a F b) :
    Above (dup h E) (dup h a) (dup h F) (dup h b) := by
  have hd : ∀ x ∈ a, InDom p x := fun _ hx ↦ hn.inDom (hp.mem hn hx)
  have hd' : ∀ x ∈ b, InDom p x := fun _ hx ↦ hn'.inDom (hp.mem hn' hx)
  refine ⟨dup_mono h ha.1, fun x hx ↦ ?_⟩
  rcases mem_dup.mp hx with hx | ⟨y, hy, rfl⟩
  · rw [m.orig ht hp hd' (hn.inDom hx), m.orig ht hp hd (hn.inDom hx), ha.2 x hx]
  · rw [m.copy ht hp hd' (hn.inDom hy), m.copy ht hp hd (hn.inDom hy), ha.2 y hy]

end Mirrors


/-- The levels of `q` consist of the nodes of `p` paired with their images. -/
structure IsDouble (p h q : ZFSet.{u}) : Prop where
  shape : ∀ z ∈ q, ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)
  nd : ∀ {j F b}, Nd q j F b ↔ ∃ E a, Nd p j E a ∧ F = dup h E ∧ b = dup h a

theorem Mirrors.exists_double (m : Mirrors T R p h) (hT : T ∈ V) (hp : IsSys T R p)
    (hpV : p ∈ V) (hh : h ∈ V) : ∃ q ∈ V, IsDouble p h q := by
  let D := fun (E F : ZFSet.{u}) ↦ (∀ x ∈ E, x ∈ F ∧ apply h x ∈ F) ∧
    ∀ x ∈ F, x ∈ E ∨ ∃ y ∈ E, apply h y = x
  have he {E F} : D E F ↔ F = dup h E := by
    refine ⟨fun hs ↦ ?_, ?_⟩
    · ext x
      refine ⟨fun hx ↦ mem_dup.mpr (hs.2 x hx), fun hx ↦ ?_⟩
      rcases mem_dup.mp hx with hx | ⟨y, hy, rfl⟩
      · exact (hs.1 _ hx).1
      · exact (hs.1 _ hy).2
    · rintro rfl
      exact ⟨fun _ hx ↦ ⟨dup_sub h _ hx, dup_image h hx⟩, fun _ hx ↦ mem_dup.mp hx⟩
  let S := fin V T
  have hS : S ∈ V := fin_mem hT
  have hω := omega_mem (M := V)
  let q := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega, ∃ E ∈ S, ∃ a ∈ S, ∃ F ∈ S, ∃ b ∈ S,
    z = ZFSet.pair n (ZFSet.pair F b) ∧ ZFSet.pair n (ZFSet.pair E a) ∈ p ∧ D E F ∧ D a b)
    (amb V T)
  have hq : q ∈ V := sep_mem_of_definable (by unfold D; zfdef) (amb_mem hT)
  refine ⟨q, hq, fun z hz ↦ ?_, fun {j F b} ↦ ⟨fun hz ↦ ?_, ?_⟩⟩
  · obtain ⟨-, n, hn, _, -, _, -, F, -, b, -, rfl, -⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨j, F, b, rfl⟩
  · obtain ⟨-, _, -, E, -, a, -, _, -, _, -, hz, hn, hF, hb⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨rfl, h'⟩ := ZFSet.pair_inj.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
    exact ⟨E, a, hn, he.mp hF, he.mp hb⟩
  · rintro ⟨E, a, hn, rfl, rfl⟩
    have hF := m.sub (hp.sub hn) fun _ hx ↦ hn.inDom hx
    have hF' := finite_dup h (hp.fin hn)
    have hb : dup h a ⊆ T := fun _ hx ↦ hF (dup_mono h (hp.mem hn) hx)
    have hb' := hF'.subset fun _ hx ↦ dup_mono h (hp.mem hn) hx
    obtain ⟨hE, ha⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hp.subset_amb hT hn)).2
    exact ZFSet.mem_sep.mpr ⟨(pair_mem_amb hT).mpr ⟨⟨hF, hF'⟩, hb, hb'⟩, _, zfNat_mem_omega j,
      E, hE, a, ha, _, (mem_fin hT).mpr ⟨hF, hF'⟩, _, (mem_fin hT).mpr ⟨hb, hb'⟩,
      rfl, hn, he.mpr rfl, he.mpr rfl⟩

theorem IsDouble.lift (d : IsDouble p h q) (hn : Nd p j E a) : Nd q j (dup h E) (dup h a) :=
  d.nd.mpr ⟨_, _, hn, rfl, rfl⟩

theorem IsDouble.dom (d : IsDouble p h q) :
    InDom q x ↔ InDom p x ∨ ∃ y, InDom p y ∧ apply h y = x := by
  constructor
  · rintro ⟨j, F, b, hn, hx⟩
    obtain ⟨E, a, hn', rfl, rfl⟩ := d.nd.mp hn
    rcases mem_dup.mp hx with hx | ⟨y, hy, rfl⟩
    · exact .inl (hn'.inDom hx)
    · exact .inr ⟨y, hn'.inDom hy, rfl⟩
  · rintro (⟨j, E, a, hn, hx⟩ | ⟨y, ⟨j, E, a, hn, hy⟩, rfl⟩)
    · exact (d.lift hn).inDom (dup_sub h E hx)
    · exact (d.lift hn).inDom (dup_image h hy)

end TopologyByExample.Forcing.CompactLSpaces
