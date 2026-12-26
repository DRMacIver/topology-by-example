/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactMarker
public import TopologyByExample.OpenProblems.Resolved.ContactOrbit

/-!
# Realising prescribed doubly transitive groups

Starting with the marked ultrafilter and its orbit we may retain a convergent
sequence by including all free ultrafilters on its translates. These extra
ultrafilters are never isolated, so the rigidity argument still applies.
With the empty sequence we get a topology in which every compact set is finite.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.Spaces

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {X G : Type} [Group G] [MulAction G X]

private def family (G : Type) [Group G] [MulAction G X] (p : Ultrafilter X)
    (S : Set X) : Set (Ultrafilter X) :=
  {q | ∃ (g : G) (r : Ultrafilter X),
    (r = p ∨ (r : Filter X) ≤ cofinite ∧ S ∈ r) ∧ q = r.map (fun y ↦ g • y)}

variable {p : Ultrafilter X} {S : Set X}

private theorem family_mem (G : Type) [Group G] [MulAction G X] {q : Ultrafilter X}
    (h : q = p ∨ (q : Filter X) ≤ cofinite ∧ S ∈ q) : q ∈ family G p S :=
  ⟨1, q, h, by simp⟩

private theorem stable (g : G) :
    ∀ q ∈ family G p S, q.map (fun y ↦ g • y) ∈ family G p S := by
  rintro _ ⟨a, r, hr, rfl⟩
  exact ⟨g * a, r, hr, by simp [Function.comp_def, mul_smul]⟩

private theorem on_set {q : Ultrafilter X} (hf : (q : Filter X) ≤ cofinite)
    (hs : S ∈ q) {U : Set X} (hu : (S \ U).Finite) : U ∈ q := by
  refine mem_of_superset (inter_mem hs (hf hu.compl_mem_cofinite)) ?_
  exact fun _ h ↦ by_contra fun n ↦ h.2 ⟨h.1, n⟩

private theorem orbit (q : Ultrafilter X) (hq : q ∈ family G p S) (B : Set X) (hb : B ∈ q)
    (hi : ∀ r ∈ family G p S, B ∈ r → r = q) : ∃ g : G, q = p.map (fun x ↦ g • x) := by
  obtain ⟨g, r, hr, rfl⟩ := hq
  rcases hr with rfl | ⟨hf, hs⟩
  · exact ⟨g, rfl⟩
  let t := fun x : X ↦ g • x
  have hbr : S ∩ t ⁻¹' B ∈ r := inter_mem hs (Ultrafilter.mem_map.mp hb)
  have hinf : (S ∩ t ⁻¹' B).Infinite :=
    fun h ↦ Filter.compl_notMem hbr (hf h.compl_mem_cofinite)
  have hfree : ThinTopology.Free {r} := by rintro _ (rfl : _ = r); exact hf
  obtain ⟨D, hd, hiD, hlarge⟩ := ThinTopology.thin {r} (countable_singleton _) hfree hinf
  have : (cofinite ⊓ 𝓟 D).NeBot := hiD.cofinite_inf_principal_neBot
  let u := Ultrafilter.of (cofinite ⊓ 𝓟 D)
  have hu : (u : Filter X) ≤ cofinite ⊓ 𝓟 D := Ultrafilter.of_le _
  have hd' : D ∈ u := le_principal_iff.mp (hu.trans inf_le_right)
  have hum : u.map t ∈ family G p S :=
    ⟨g, u, .inr ⟨hu.trans inf_le_left, mem_of_superset hd' (hd.trans inter_subset_left)⟩, rfl⟩
  have eq : u.map t = r.map t := hi _ hum
    (Ultrafilter.mem_map.mpr (mem_of_superset hd' (hd.trans inter_subset_right)))
  have he := congrArg (fun v : Ultrafilter X ↦ v.map (fun y ↦ g⁻¹ • y)) eq
  have hur : u = r := by simpa [t, Function.comp_def] using he
  exact (Filter.compl_notMem (hur ▸ hd' : D ∈ r) (hlarge r rfl)).elim

/-- An isolated family of free ultrafilters still kills all infinite compact sets,
even if the family is uncountable. -/
private theorem finite_of_isolated [TopologicalSpace X] {F : Set (Ultrafilter X)}
    (free : ThinTopology.Free F)
    (iso : ∀ q ∈ F, ∃ B ∈ q, ∀ v ∈ F, B ∈ v → v = q)
    {K : Set X} (hk : @IsCompact X (ThinTopology.topology F) K) : K.Finite := by
  by_contra hi
  have thin : ∃ A ⊆ K, A.Infinite ∧ ThinTopology.Large F Aᶜ := by
    by_cases h : ∃ q ∈ F, K ∈ q
    · obtain ⟨q, hq, hK⟩ := h
      obtain ⟨B, hb, hB⟩ := iso q hq
      have hKB : (K ∩ B).Infinite :=
        fun h ↦ Filter.compl_notMem (inter_mem hK hb) (free _ hq h.compl_mem_cofinite)
      have hf : ThinTopology.Free {q} := by rintro _ (rfl : _ = q); exact free _ hq
      obtain ⟨A, ha, hiA, ht⟩ := ThinTopology.thin {q} (countable_singleton _) hf hKB
      refine ⟨A, ha.trans inter_subset_left, hiA, fun v hv ↦ ?_⟩
      apply Ultrafilter.compl_mem_iff_notMem.mpr
      intro hvA
      obtain rfl := hB v hv (mem_of_superset hvA (ha.trans inter_subset_right))
      exact Filter.compl_notMem hvA (ht _ rfl)
    exact ⟨K, Subset.rfl, hi, fun q hq ↦ Ultrafilter.compl_mem_iff_notMem.mpr
      fun he ↦ h ⟨q, hq, he⟩⟩
  obtain ⟨A, ha, hinf, ht⟩ := thin
  have ho {U : Set X} (hu : U ⊆ A) : @IsOpen X (ThinTopology.topology F) Uᶜ :=
    (ThinTopology.isOpen_iff F).mpr fun x hx ↦ ⟨univ, Uᶜ, isOpen_univ, mem_univ x,
      fun p hp ↦ mem_of_superset (ht p hp) (compl_subset_compl.mpr hu), hx, inter_subset_right⟩
  let := ThinTopology.topology F
  have hclosed : IsClosed A := isOpen_compl_iff.mp (ho Subset.rfl)
  have hd : IsDiscrete A := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦ ?_
    refine ⟨(A \ {x})ᶜ, ho sdiff_subset, ?_⟩
    ext y
    exact ⟨fun hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩, by
      rintro rfl
      exact ⟨fun h ↦ h.2 rfl, hx⟩⟩
  exact hinf ((show IsCompact A from (inter_eq_self_of_subset_right ha) ▸
    hk.inter_right hclosed).finite hd)

/-- The refinement realises the action, optionally retaining a prescribed
convergent set whose translated points eventually carry second colour zero.
The refinement preserves density of every previously open dense set. -/
public theorem decorated_dense
    {D : Set X} {c : X → Color} (r : Rich G c D) (sep : Separates G c)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (x₀ : X) (S : Set X)
    (conv : ∀ U ∈ @nhds X (coarse G c) x₀, (S \ U).Finite)
    (avoid : ∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite) :
    ∃ (t : TopologicalSpace X), t ≤ coarse G c ∧
      (∀ U : Set X, @IsOpen X (coarse G c) U → @Dense X (coarse G c) U → Dense U) ∧
      T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      (∀ g : G, g ≠ 1 → Contact X {x | g • x ≠ x}) ∧
      Contact X D ∧ IsCompact (insert x₀ S) ∧ IsOpen {x | (c x).2 ≠ 2} ∧
      (S = ∅ → ∀ K : Set X, IsCompact K → K.Finite) := by
  let := coarse G c
  have : T2Space X := coarse_t2 sep
  obtain ⟨p, hf, hl, hcat, ha, hmark⟩ := marker r x₀
  let F := family G p S
  have hp : p ∈ F := family_mem G (.inl rfl)
  have free : ThinTopology.Free F := by
    rintro _ ⟨a, u, hu, rfl⟩
    apply (MulAction.injective a).tendsto_cofinite.mono_left
    rcases hu with rfl | h
    · exact hf
    exact h.1
  have cl (u : Ultrafilter X) (hu : (u : Filter X) ≤ cofinite) (hs : S ∈ u) :
      (u : Filter X) ≤ 𝓝 x₀ := fun U hU ↦ on_set hu hs (conv U hU)
  have lim : ∀ q ∈ F, ∃ x, (q : Filter X) ≤ 𝓝 x := by
    rintro _ ⟨a, u, hu, rfl⟩
    refine ⟨a • x₀, ((coarse_shift c a).tendsto x₀).mono_left ?_⟩
    rcases hu with rfl | ⟨h, hs⟩
    · exact hl
    exact cl _ h hs
  have reach := trans x₀
  have hits : ThinTopology.Hits F := by
    rintro U hu ⟨x, hx⟩
    obtain ⟨a, rfl⟩ := reach x
    exact ⟨_, stable a _ hp, Ultrafilter.mem_map.mpr
      (hl ((hu.preimage (coarse_shift c a)).mem_nhds hx))⟩
  have marks (q : Ultrafilter X) (hq : q ∈ F) :
      q = p ∨ {x | (c x).2 = 0} ∈ q := by
    obtain ⟨a, u, hu, rfl⟩ := hq
    rcases hu with rfl | ⟨h, hs⟩
    · by_cases e : a = 1
      · exact .inl (by simp [e])
      exact .inr (Ultrafilter.mem_map.mpr (hmark a e))
    exact .inr (Ultrafilter.mem_map.mpr (on_set h hs (avoid a)))
  have iso (q : Ultrafilter X) (hq : q ∈ F) (h : {x | (c x).2 = 1} ∈ q) : q = p := by
    rcases marks q hq with e | he
    · exact e
    obtain ⟨x, hx, hy⟩ := Ultrafilter.nonempty_of_mem (inter_mem h he)
    exact (one_ne_zero ((show (c x).2 = 1 from hx).symm.trans hy)).elim
  have test : ThinTopology.Large F {x | (c x).2 ≠ 2} := by
    intro q hq
    rcases marks q hq with rfl | he
    · exact mem_of_superset ha fun x hx ↦ by
        change (c x).2 ≠ 2; rw [show (c x).2 = 1 from hx]; decide
    exact mem_of_superset he fun x hx ↦ by
      change (c x).2 ≠ 2; rw [show (c x).2 = 0 from hx]; decide
  have contact := coarse_contact r
  have dense (U : Set X) (ho : IsOpen U) (hd : Dense U) :
      @Dense X (ThinTopology.topology F) U := by
    have he := ThinTopology.closure_eq F hits ho (ThinTopology.large_univ F)
    rw [inter_univ] at he
    intro x
    rw [he]
    exact hd x
  refine ⟨ThinTopology.topology F, fun _ hu ↦ ThinTopology.isOpen F hu, dense,
    ThinTopology.t2 F, connected_refinement contact hits,
    fun g ↦ ThinTopology.continuous F (coarse_shift c g) (stable g),
    rigidity_moved (R := Eq) ⟨fun _ ↦ rfl, Eq.symm, Eq.trans⟩
      (fun g _ _ h ↦ congrArg (fun x ↦ g • x) h) separation_eq
      (coarse_moved r) (coarse_shift c) free hits lim stable reach hp hl hcat ha iso
      (fun q hq B hb hi _ ↦ orbit q hq B hb hi),
    fun g hg ↦ contact_refinement (coarse_moved r g hg) hits,
    contact_refinement contact hits, ?_, ?_, ?_⟩
  · rw [@isCompact_iff_ultrafilter_le_nhds' X (ThinTopology.topology F)]
    intro q hq
    rcases q.le_cofinite_or_eq_pure with h | ⟨y, rfl⟩
    · have hs : S ∈ q := mem_of_superset
        (inter_mem hq (h (finite_singleton x₀).compl_mem_cofinite))
        (fun _ hy ↦ hy.1.resolve_left hy.2)
      exact ⟨x₀, mem_insert _ _, ThinTopology.le_nhds F
        (family_mem G (.inr ⟨h, hs⟩)) (cl _ h hs)⟩
    · exact ⟨y, hq, @pure_le_nhds X (ThinTopology.topology F) y⟩
  · exact (ThinTopology.isOpen_iff F).mpr fun x hx ↦
      ⟨univ, _, isOpen_univ, mem_univ x, test, hx, inter_subset_right⟩
  intro he K hk
  have iso' (q : Ultrafilter X) (hq : q ∈ F) :
      ∃ B ∈ q, ∀ v ∈ F, B ∈ v → v = q := by
    obtain ⟨g, u, hu, rfl⟩ := hq
    rcases hu with rfl | ⟨_, hu⟩
    · let b (x : X) := g⁻¹ • x
      refine ⟨b ⁻¹' {x | (c x).2 = 1}, Ultrafilter.mem_map.mpr ?_, fun v hv hb ↦ ?_⟩
      · simpa [b] using ha
      · have eq : v.map b = u := iso _ (stable g⁻¹ v hv) (Ultrafilter.mem_map.mpr hb)
        rw [← eq, Ultrafilter.map_map]
        simp [b, Function.comp_def]
    exact (Ultrafilter.nonempty_of_mem hu |>.ne_empty he).elim
  exact finite_of_isolated free iso' hk

/-- The refinement realises the action, optionally retaining a prescribed
convergent set whose translated points eventually carry second colour zero. -/
public theorem decorated_coarse
    {D : Set X} {c : X → Color} (r : Rich G c D) (sep : Separates G c)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (x₀ : X) (S : Set X)
    (conv : ∀ U ∈ @nhds X (coarse G c) x₀, (S \ U).Finite)
    (avoid : ∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite) :
    ∃ (t : TopologicalSpace X), t ≤ coarse G c ∧ T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      (∀ g : G, g ≠ 1 → Contact X {x | g • x ≠ x}) ∧
      Contact X D ∧ IsCompact (insert x₀ S) ∧ IsOpen {x | (c x).2 ≠ 2} ∧
      (S = ∅ → ∀ K : Set X, IsCompact K → K.Finite) := by
  obtain ⟨t, le, -, h⟩ := decorated_dense r sep trans x₀ S conv avoid
  exact ⟨t, le, h⟩

/-- The refinement realises the action, optionally retaining a prescribed
convergent set whose translated points eventually carry second colour zero. -/
public theorem decorated_rich
    {D : Set X} {c : X → Color} (r : Rich G c D) (sep : Separates G c)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (x₀ : X) (S : Set X)
    (conv : ∀ U ∈ @nhds X (coarse G c) x₀, (S \ U).Finite)
    (avoid : ∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite) :
    ∃ (_ : TopologicalSpace X), T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      (∀ g : G, g ≠ 1 → Contact X {x | g • x ≠ x}) ∧
      Contact X D ∧ IsCompact (insert x₀ S) ∧ IsOpen {x | (c x).2 ≠ 2} ∧
      (S = ∅ → ∀ K : Set X, IsCompact K → K.Finite) := by
  obtain ⟨t, -, h⟩ := decorated_coarse r sep trans x₀ S conv avoid
  exact ⟨t, h⟩

/-- The finite fixed set version of the decorated action theorem. -/
public theorem decorated
    {D : Set X} {c : X → Color} (r : Rich G c D) (sep : Separates G c)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (_fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    (x₀ : X) (S : Set X)
    (conv : ∀ U ∈ @nhds X (coarse G c) x₀, (S \ U).Finite)
    (avoid : ∀ g : G, (S \ {x | (c (g • x)).2 = 0}).Finite) :
    ∃ (_ : TopologicalSpace X), T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      Contact X D ∧ IsCompact (insert x₀ S) ∧ IsOpen {x | (c x).2 ≠ 2} ∧
      (S = ∅ → ∀ K : Set X, IsCompact K → K.Finite) := by
  obtain ⟨t, ht, h, hc, he, -, hs⟩ := decorated_rich r sep trans x₀ S conv avoid
  exact ⟨t, ht, h, hc, he, hs⟩

/-- Transitivity from double transitivity. -/
public theorem of_two [Infinite X]
    (trans : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v) :
    ∀ x y : X, ∃ g : G, g • x = y := by
  intro x y
  obtain ⟨a, ha⟩ := exists_ne x
  obtain ⟨b, hb⟩ := exists_ne y
  obtain ⟨g, h, _⟩ := trans _ _ _ _ ha.symm hb.symm
  exact ⟨g, h⟩

/-- With no retained sequence the space has only finite compact sets. -/
public theorem thin_on [Countable G] [Countable X] [Infinite X] {D : Set X} (hd : D.Infinite)
    (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite) :
    ∃ (_ : TopologicalSpace X), T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      Contact X D ∧ ∀ K : Set X, IsCompact K → K.Finite := by
  obtain ⟨c, r, sep⟩ := rich_exists G X hd trans fin
  obtain ⟨x, _⟩ := r.color (0, 0)
  obtain ⟨t, ht, hp, hc, he, hD, _, _, hf⟩ :=
    decorated r sep trans fin x ∅ (by simp) (by simp)
  exact ⟨t, ht, hp, hc, he, hD, hf rfl⟩

/-- A realisation in which every compact set is finite. -/
public theorem thin_action (G X : Type) [Group G] [Countable G] [Countable X] [Infinite X]
    [MulAction G X]
    (trans : ∀ x y u v : X, x ≠ y → u ≠ v → ∃ g : G, g • x = u ∧ g • y = v)
    (fin : ∀ g : G, g ≠ 1 → {x : X | g • x = x}.Finite) :
    ∃ (_ : TopologicalSpace X), T2Space X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧
      ∀ K : Set X, IsCompact K → K.Finite := by
  have h := of_two trans
  obtain ⟨t, ht, hc, hcont, he, _, hf⟩ :=
    thin_on infinite_univ h fun g hg ↦ (fin g hg).subset fun _ hx ↦ hx.2
  exact ⟨t, ht, hc, hcont, he, hf⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
