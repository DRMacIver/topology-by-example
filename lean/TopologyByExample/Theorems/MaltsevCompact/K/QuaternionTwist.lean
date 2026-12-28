/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.QuaternionMatrix
public import TopologyByExample.Theorems.MaltsevCompact.K.Group

/-!
# The K-theory relation on an equivariant quaternion sphere

An equivariant map into the sphere gives an explicit isomorphism
between a doubled bundle and its two character twists. Hence every
class satisfies the corresponding identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

variable {χ : G →* Circle} {q : X → Q}

theorem sphere_iso (hq : Continuous q) (he : ∀ g x, q (X.act g x) = scalar (χ g) * q x)
    (E : Bundle X) : (E.add E).Iso ((E.twist χ).add (E.twist χ⁻¹)) := by
  let F := E.add E
  let H := (E.twist χ).add (E.twist χ⁻¹)
  let T := fun x ↦ rows E.V (first (q x)) (second (q x))
  let S := fun x ↦ rows E.V (star (first (q x))) (-second (q x))
  have hT : Continuous T := continuous_rows (continuous_first.comp hq) (continuous_second.comp hq)
  have hS : Continuous S := continuous_rows (continuous_first.comp hq).star
    (continuous_second.comp hq).neg
  have ti (x v) : S x (T x v) = v := rows_left _ _ (sphere_coords (q x)) v
  have si (x v) : T x (S x v) = v := rows_right _ _ (sphere_coords (q x)) v
  have tp (x v) : T x (F.p x v) = H.p x (T x v) :=
    rows_map _ _ (E.p x) v
  have sp (x v) : S x (H.p x v) = F.p x (S x v) :=
    rows_map _ _ (E.p x) v
  have te (g x v) : T (X.act g x) (F.V.act g v) = H.V.act g (T x v) := by
    unfold T
    rw [he, rows_scalar]
    have hm : rows E.V (first (q x)) (second (q x)) (F.V.act g v) =
        (E.V.act g (T x v).1, E.V.act g (T x v).2) := rows_map _ _ (E.V.act g) v
    rw [hm]
    rfl
  have se (g x v) : S (X.act g x) (H.V.act g v) = F.V.act g (S x v) := by
    apply (show LeftInverse (S (X.act g x)) (T (X.act g x)) from ti _).injective
    rw [te,si,si]
  exact ⟨⟨T, hT, fun x v h ↦ (tp x v).symm.trans (congrArg (T x) h), fun g x v _ ↦ te g x v⟩,
    ⟨S, hS, fun x v h ↦ (sp x v).symm.trans (congrArg (S x) h), fun g x v _ ↦ se g x v⟩,
    fun x v _ ↦ ti x v, fun x v _ ↦ si x v⟩

theorem sphere_relation (hq : Continuous q) (he : ∀ g x, q (X.act g x) = scalar (χ g) * q x)
    (a : K₀ X) : twist χ a + twist χ⁻¹ a = a + a := by
  have h (E : Bundle X) : twist χ (k E) + twist χ⁻¹ (k E) = k E + k E := by
    rw [twist_k, twist_k, ← k_add, ← k_add]
    exact (sphere_iso hq he E).eq.symm
  obtain ⟨E,F,rfl⟩ := represent a
  rw [map_sub,map_sub,sub_add_sub_comm,h,h,sub_add_sub_comm]

end TopologyByExample.MaltsevCompact.K
