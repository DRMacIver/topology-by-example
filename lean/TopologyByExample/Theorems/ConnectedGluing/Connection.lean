/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Atlas
public import TopologyByExample.Theorems.ConnectedGluing.Genealogy
public import Mathlib.Topology.Perfect

/-!
# Connected regions in the countable gluing

Colour the retained reference roots. At every label there is a fan
witness that these colours are locally constant, even at an omitted
label. This gives a continuous two-colouring on the connected carrier.
Fresh ports then force the same colour throughout each retained sheet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.ConnectedGluing

/-! ## Regions grown from starting roots

A region keeps a prescribed set of reference roots, every nonroot
descended from a chosen family of starting roots, and all the open
sheet parts indexed by that family. The two sets of labels may differ.
Deleting any omitted roots leaves a saturated colour window in each
retained sheet.
-/

section

namespace Atlas

variable {s : Seed} {J K : Type} {u : J → s.D → K} (a : Atlas s u)

/-- The seed window remains available on any subspace containing all
non-port points of the given sheet. -/
lemma window {S : Set a.X} {f : a.X → Bool} (hf : ContinuousOn f S) (i : J)
    (hs : ∀ z, z ∉ range s.port → a.sheet i z ∈ S)
    (z : s.Z) (hz : a.sheet i z ∈ S) :
    ∃ V : Set BaireSeq, IsOpen V ∧ s.project z ∈ V ∧
      ∀ x, a.sheet i x ∈ S → s.project x ∈ V → f (a.sheet i x) = f (a.sheet i z) := by
  let T := s.project '' (a.sheet i ⁻¹' S)ᶜ
  have hT : T ⊆ s.D := by
    rintro _ ⟨v, hv, rfl⟩
    have hp : v ∈ range s.port := by_contra fun hn ↦ hv (hs _ hn)
    exact show v ∈ s.project ⁻¹' s.D from s.preimage.symm ▸ hp
  have he (x) : s.project x ∉ T ↔ a.sheet i x ∈ S := by
    refine ⟨fun h ↦ by_contra fun hn ↦ h ⟨x, hn, rfl⟩, ?_⟩
    rintro hx ⟨v, hv, h⟩
    obtain ⟨d, rfl⟩ : v ∈ range s.port := by_contra fun hn ↦ hv (hs _ hn)
    have hx' := s.unique x d (h.symm.trans (s.project_port d))
    exact hv (show a.sheet i (s.port d) ∈ S from hx' ▸ hx)
  have hc : ContinuousOn (f ∘ a.sheet i) (s.project ⁻¹' T)ᶜ :=
    hf.comp (a.embedding i).continuous.continuousOn (fun x h ↦ (he x).mp h)
  obtain ⟨V, ho, hv, h⟩ := s.window T hT _ hc z ((he z).mpr hz)
  exact ⟨V, ho, hv, fun x hx ↦ h x ((he x).mpr hx)⟩

end Atlas

namespace Schedule

variable {s : Seed} {Y : Type} [TopologicalSpace Y] (t : Schedule s Y) (a : Atlas s t.attach)

/-- Keep the roots over `A` and all children and open sheet parts whose
genealogy begins in `L`. -/
def region (L A : Set Y) : Set a.X :=
  {x | (∃ z ∈ A, a.core (t.root z) = x) ∨
    (∃ i u hu, i.1.2 ∈ L ∧ a.core (t.child i u hu) = x) ∨
    ∃ i v, i.1.2 ∈ L ∧ v ∉ range s.port ∧ a.sheet i v = x}

variable {L A : Set Y}

lemma region_root {z : Y} (hz : z ∈ A) : a.core (t.root z) ∈ t.region a L A :=
  .inl ⟨z, hz, rfl⟩

lemma region_child (i : t.Index) (hi : i.1.2 ∈ L) (u : s.D)
    (hu : u ∉ range (t.fan i.2).w) : a.core (t.child i u hu) ∈ t.region a L A :=
  .inr (.inl ⟨i, u, hu, hi, rfl⟩)

lemma region_off (i : t.Index) (hi : i.1.2 ∈ L) (v : s.Z)
    (hv : v ∉ range s.port) : a.sheet i v ∈ t.region a L A :=
  .inr (.inr ⟨i, v, hi, hv, rfl⟩)

lemma region_fresh (i : t.Index) (hi : i.1.2 ∈ L) (u : s.D)
    (hu : u ∉ range (t.fan i.2).w) : a.sheet i (s.port u) ∈ t.region a L A := by
  rw [a.ports, t.attach_fresh i u hu]
  exact t.region_child a i hi u hu

lemma region_univ : t.region a univ univ = univ := by
  apply eq_univ_of_forall
  intro x
  rcases a.cases x with ⟨k, rfl⟩ | ⟨i, z, hz, rfl⟩
  · rcases t.root_or_child k with he | ⟨i, u, hu, rfl⟩
    · rw [he]
      exact t.region_root a (mem_univ _)
    exact t.region_child a i (mem_univ _) u hu
  exact t.region_off a i (mem_univ _) z hz

lemma region_core (k : t.Core) (hk : a.core k ∈ t.region a L A) :
    (k = t.root k.2 ∧ k.2 ∈ A) ∨ (k ≠ t.root k.2 ∧ k.2 ∈ L) := by
  rcases hk with ⟨z, hz, he⟩ | ⟨i, u, hu, hi, he⟩ | ⟨i, v, -, hv, he⟩
  · obtain rfl := a.injective he
    exact .inl ⟨rfl, hz⟩
  · obtain rfl := a.injective he
    exact .inr ⟨fun h ↦ List.cons_ne_nil _ _ (congrArg Prod.fst h), hi⟩
  exact (hv (a.only i v ⟨k, he.symm⟩)).elim

lemma region_bulk (i : t.Index) (v : s.Z) (hv : v ∉ range s.port)
    (h : a.sheet i v ∈ t.region a L A) : i.1.2 ∈ L := by
  rcases h with ⟨_, _, he⟩ | ⟨_, _, _, _, he⟩ | ⟨j, w, hj, -, he⟩
  · exact (hv (a.only _ _ ⟨_, he⟩)).elim
  · exact (hv (a.only _ _ ⟨_, he⟩)).elim
  rw [a.separate i j v w he.symm hv]
  exact hj

/-- Disjoint choices of starting labels and retained labels give disjoint regions. -/
theorem region_disjoint {T B : Set Y} (hl : Disjoint L T) (ha : Disjoint A B) :
    Disjoint (t.region a L A) (t.region a T B) := by
  rw [disjoint_left]
  intro x hx hy
  rcases a.cases x with ⟨k, rfl⟩ | ⟨i, v, hv, rfl⟩
  · rcases t.region_core a k hx with h | h <;> rcases t.region_core a k hy with g | g
    · exact disjoint_left.mp ha h.2 g.2
    · exact g.1 h.1
    · exact h.1 g.1
    · exact disjoint_left.mp hl h.2 g.2
  exact disjoint_left.mp hl (t.region_bulk a i v hv hx) (t.region_bulk a i v hv hy)

/-- Every label occurs at a fresh core point of the region. -/
lemma fresh_core [Countable Y] [Nontrivial Y] (hl : L.Nonempty) (z : Y) :
    ∃ k, k.2 ∈ L ∧ t.label k = z ∧ a.core k ∈ t.region a L A := by
  obtain ⟨b, hb⟩ := hl
  obtain ⟨y, hy⟩ := exists_ne z
  obtain ⟨u, hu, hz⟩ := (t.fan y).fresh_label s.dense hy.symm
  exact ⟨t.child (t.root b, y) u hu, hb, hz, t.region_child a _ hb u hu⟩

/-- On the carrier a fan test determines a local colour around its apex. -/
lemma apex {f : a.X → Bool} (hf : ContinuousOn f (t.region a L A))
    (k : t.Core) (hk : k.2 ∈ L) (y : Y) (hy : a.core (t.ref k y) ∈ t.region a L A) :
    ∀ᶠ z in 𝓝 y, a.core (t.ref k z) ∈ t.region a L A →
      f (a.core (t.ref k z)) = f (a.core (t.ref k y)) := by
  let i : t.Index := (k, y)
  have he (z) : a.sheet i (s.port ((t.fan y).w z)) = a.core (t.ref k z) := by
    rw [a.ports, t.attach_fan i]
  obtain ⟨V, hv, hV, hc⟩ := a.window hf i (t.region_off a i hk)
    (s.port ((t.fan y).w y)) (by rwa [he])
  rw [s.project_port] at hV
  filter_upwards [(t.fan y).apex.preimage_mem_nhds (hv.mem_nhds hV)] with z hz
  intro h
  rw [← he, ← he]
  exact hc _ (by rwa [he]) (by rw [s.project_port]; exact hz)

end Schedule

end

namespace Schedule

variable {s : Seed} {Y : Type} [TopologicalSpace Y] {A L : Set Y}

private lemma dense_uniform [ConnectedSpace Y] (ha : Dense A) (F : Y → Bool)
    (h : ∀ y : Y, ∃ b : Bool, ∀ᶠ z in 𝓝 y, z ∈ A → F z = b) :
    ∃ b, ∀ z ∈ A, F z = b := by
  choose c hc using h
  have hcon : Continuous c := by
    apply continuous_iff_continuousAt.mpr
    intro y
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_eventually_nhds.mpr (hc y)] with z hz
    obtain ⟨v, hv, h1, h2⟩ := ha.inter_nhds_nonempty (hz.and (hc z))
    exact (h1 hv).symm.trans (h2 hv)
  obtain ⟨b, hb⟩ := ha.nonempty
  refine ⟨c b, fun z hz ↦ ((hc z).self_of_nhds hz).trans ?_⟩
  exact (isPreconnected_univ.image c hcon.continuousOn).subsingleton
    (mem_image_of_mem _ (mem_univ z)) (mem_image_of_mem _ (mem_univ b))

variable (t : Schedule s Y) (a : Atlas s t.attach)
variable [Countable Y] [ConnectedSpace Y] [Nontrivial Y] [T1Space Y]

omit [T1Space Y] in
private lemma root_uniform (hl : L.Nonempty) (ha : Dense A)
    {f : a.X → Bool} (hf : ContinuousOn f (t.region a L A)) :
    ∃ b, ∀ z ∈ A, f (a.core (t.root z)) = b := by
  refine dense_uniform ha (fun z ↦ f (a.core (t.root z))) ?_
  intro y
  by_cases hy : y ∈ A
  · obtain ⟨w, hw⟩ := hl
    refine ⟨f (a.core (t.root y)), ?_⟩
    have h := t.apex a hf (t.root w) hw y (by rw [ref_root]; exact t.region_root a hy)
    filter_upwards [h] with z hz
    simp only [ref_root] at hz
    exact fun hza ↦ hz (t.region_root a hza)
  obtain ⟨k, hk, he, hm⟩ := t.fresh_core a (A := A) hl y
  refine ⟨f (a.core k), ?_⟩
  have hyk : t.ref k y = k := by rw [← he, ref_label]
  filter_upwards [t.apex a hf k hk y (by rwa [hyk])] with z hz
  intro hza
  have hne : z ≠ t.label k := fun h ↦ hy ((h.trans he) ▸ hza)
  rw [hyk, ref, ite_eq_right hne] at hz
  exact hz (t.region_root a hza)

omit [Countable Y] in
private lemma core_uniform (ha : Dense A) {f : a.X → Bool}
    (hf : ContinuousOn f (t.region a L A)) {b : Bool}
    (hb : ∀ z ∈ A, f (a.core (t.root z)) = b)
    (k : t.Core) (hk : a.core k ∈ t.region a L A) :
    f (a.core k) = b := by
  rcases t.region_core a k hk with ⟨e, hz⟩ | ⟨-, hl⟩
  · rw [e]
    exact hb _ hz
  have h := t.apex a hf k hl (t.label k) (by rwa [ref_label])
  obtain ⟨z, ⟨hz, hn⟩, he⟩ := (ha.sdiff_finite (finite_singleton (t.label k))).inter_nhds_nonempty h
  change z ≠ t.label k at hn
  have hz' : t.ref k z = t.root z := by rw [ref, ite_eq_right hn]
  have h' := he (by rw [hz']; exact t.region_root a hz)
  rw [ref_label, hz'] at h'
  exact h'.symm.trans (hb z hz)

private lemma uniform (hl : L.Nonempty) (ha : Dense A)
    {f : a.X → Bool} (hf : ContinuousOn f (t.region a L A)) :
    ∃ b, ∀ x ∈ t.region a L A, f x = b := by
  obtain ⟨b, hb⟩ := t.root_uniform a hl ha hf
  have hc := t.core_uniform a ha hf hb
  refine ⟨b, fun x hx ↦ ?_⟩
  rcases a.cases x with ⟨k, rfl⟩ | ⟨i, z, hz, rfl⟩
  · exact hc k hx
  have hi := t.region_bulk a i z hz hx
  obtain ⟨V, hv, hvz, he⟩ := a.window hf i (t.region_off a i hi) z hx
  obtain ⟨u, hu, huv⟩ := (t.fan i.2).fresh s.dense hv ⟨_, hvz⟩
  have h := t.region_fresh a (A := A) i hi u hu
  rw [← he (s.port u) h (by rw [s.project_port]; exact huv)]
  rw [a.ports] at h ⊢
  exact hc _ h

/-- One starting label and a dense family of retained roots suffice for
connectedness, and additional starting labels are harmless. -/
theorem region_connected (hl : L.Nonempty) (ha : Dense A) :
    IsConnected (t.region a L A) := by
  obtain ⟨z, hz⟩ := ha.nonempty
  refine ⟨⟨_, t.region_root a hz⟩, isPreconnected_of_forall_constant ?_⟩
  intro f hf x hx y hy
  obtain ⟨b, hb⟩ := t.uniform a hl ha hf
  exact (hb x hx).trans (hb y hy).symm

/-- The entire gluing is connected. -/
theorem connected : ConnectedSpace a.X := by
  have h := t.region_connected a univ_nonempty dense_univ
  rw [t.region_univ] at h
  exact connectedSpace_iff_univ.mpr h

end Schedule

end TopologyByExample.ConnectedGluing
