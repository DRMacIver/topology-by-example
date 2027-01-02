/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.SequentialScott.TokenBasis

/-!
# Local compactness, Fréchet–Urysohn and failure of sobriety

The abstract counterexample theorem only requires a grid. No countability
assumption on any principal upper set appears in this step.

The compact levels and final arguments adapt the construction in
TopologyByExample.Spaces.HeCompact and HeDcpo.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.SequentialScott.Tokens

variable {R : Type} [LinearOrder R] {G : Grid R}

theorem converges {ι : Type} {f : Filter ι} {p : ι → X G} {x : X G}
    (ht : ∀ s < x.ht, ∀ᶠ i in f, s < (p i).ht)
    (hm : ∀ z ∉ x.E, ∀ᶠ i in f, z ∉ (p i).E) : Tendsto p f (𝓝 x) := by
  intro V hv
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  obtain ⟨s, F, ⟨hs, ha⟩, h⟩ := basis ho hx
  change ∀ᶠ i in f, p i ∈ V
  filter_upwards [ht _ hs, (eventually_all_finite F.finite_toSet).mpr fun z hz ↦ hm z (ha z hz)]
    with i hi hi'
  exact hu (h ⟨hi, hi'⟩)

/-- A compact set of labels with fixed height and finitely many exclusions. -/
def level (G : Grid R) (s : ℚ) (F : Finset (Token R)) : Set (X G) :=
  {x | ∃ E, ∃ (he : Strict G s E) (hb : Below E x.rk),
    (∀ z ∈ F, z ∉ E) ∧ x = label he hb}

theorem compact_level (G : Grid R) (s : ℚ) (F : Finset (Token R)) :
    IsCompact (level G s F) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have he : ∀ᶠ x in (f : Filter (X G)), x ∈ level G s F := hf
  have hex (x : X G) : ∃ E, Strict G s E ∧ (∀ z ∈ F, z ∉ E) ∧
      (x ∈ level G s F → Below E x.rk ∧ x.E = labeled s x.rk E ∧ x.ht = s) := by
    by_cases hx : x ∈ level G s F
    · obtain ⟨E, hs, hb, h, e⟩ := hx
      exact ⟨E, hs, h, fun _ ↦ ⟨hb, congrArg X.E e, congrArg X.ht e⟩⟩
    exact ⟨∅, strict_empty _ _, fun _ _ h ↦ h.elim, fun h ↦ (hx h).elim⟩
  choose p hp hm hx using hex
  let E := limSet f p
  have hs : Strict G s E := strict_lim _ _ hp
  have hr : ∃ a, Below E a ∧ ∀ b, (∀ᶠ x in (f : Filter (X G)), x.rk = b) → b = a := by
    by_cases h : ∃ b, ∀ᶠ x in (f : Filter (X G)), x.rk = b
    · obtain ⟨a, ha⟩ := h
      refine ⟨a, fun z hz ↦ ?_, fun b hb ↦ ?_⟩
      · obtain ⟨x, ⟨hl, e⟩, h⟩ := ((he.and ha).and
          (show ∀ᶠ x in (f : Filter (X G)), z ∈ p x from hz)).exists
        exact ((hx _ hl).1 _ h).trans_eq e
      obtain ⟨x, h, h'⟩ := (hb.and ha).exists
      exact h.symm.trans h'
    obtain ⟨a, ha⟩ := hs.wide.bound
    exact ⟨a, ha, fun b hb ↦ (h ⟨b, hb⟩).elim⟩
  obtain ⟨a, hb, ha⟩ := hr
  refine ⟨label hs hb, ⟨E, hs, hb, ?_, rfl⟩, ?_⟩
  · intro z hz h
    obtain ⟨x, h'⟩ := (show ∀ᶠ x in (f : Filter (X G)), z ∈ p x from h).exists
    exact hm x z hz h'
  refine converges (p := id) (f := (f : Filter (X G))) ?_ ?_
  · intro t ht
    exact he.mono fun x h ↦ lt_of_lt_of_eq (show t < s from ht) (hx x h).2.2.symm
  intro z hz
  have hm' : ∀ᶠ x in (f : Filter (X G)), z ∉ p x :=
    Ultrafilter.eventually_not.mpr fun h ↦ hz (Or.inr h)
  apply Ultrafilter.eventually_not.mpr
  intro h
  have he' : ∀ᶠ x in (f : Filter (X G)), z = ((s, 0), x.rk) := by
    filter_upwards [he, hm', h] with x hl hn hz'
    change z ∈ x.E at hz'
    rw [(hx x hl).2.1] at hz'
    exact Or.resolve_right hz' hn
  have er := ha z.2 (he'.mono fun x h ↦ (congrArg Prod.snd h).symm)
  obtain ⟨x, e⟩ := he'.exists
  have e' : z.1 = (s, 0) := congrArg Prod.fst e
  exact hz (Or.inl (Prod.ext e' er))

instance : LocallyCompactSpace (X G) where
  local_compact_nhds x U hu := by
    classical
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨s, F, hw, hs⟩ := basis ho hx
    obtain ⟨t, ⟨hst, htx⟩, ht⟩ := (Ioo_infinite hw.1).exists_notMem_finset
      (F.image fun z ↦ z.1.1)
    refine ⟨saturation (level G t F), ?_, ?_, IsCompact.saturation (compact_level G t F)⟩
    · refine mem_of_superset ((open_W G t F).mem_nhds
        (show x ∈ W G t F from ⟨htx, hw.2⟩)) ?_
      intro y hy
      obtain ⟨a, hb⟩ := y.bounds.1.bound
      exact mem_saturation_iff.mpr ⟨label (y.strict hy.1) hb, ⟨y.E, y.strict hy.1, hb, hy.2, rfl⟩,
        spec_iff.mpr fun _ h ↦ Or.inr h⟩
    intro y hy
    obtain ⟨p, ⟨E, he, hb, hm, e⟩, hp⟩ := mem_saturation_iff.mp hy
    apply hv
    apply hs
    have hle : label he hb ≤ y := e ▸ spec_iff.mp hp
    refine ⟨hst.trans_le (X.hmono hle), fun z hz h ↦ ?_⟩
    obtain rfl := Or.resolve_right (hle h) (hm z hz)
    exact ht (Finset.mem_image_of_mem (fun z : Token R ↦ z.1.1) hz)

instance : FrechetUrysohnSpace (X G) where
  closure_subset_seqClosure := by
    classical
    intro D x hx
    obtain ⟨f, hf, hle⟩ := mem_closure_iff_ultrafilter.mp hx
    obtain ⟨t, ht, hb, hl⟩ := exists_seq_strictMono_tendsto x.ht
    let p (y : X G) := if t 0 < y.ht then y.E else ∅
    have hp (y) : Strict G (t 0) (p y) := by
      unfold p
      split
      · exact y.strict ‹_›
      exact strict_empty _ _
    have hT (n : ℕ) : ∀ᶠ y in (f : Filter (X G)), y ∈ D ∧ t n < y.ht :=
      Eventually.and (show ∀ᶠ y in (f : Filter (X G)), y ∈ D from hf)
        (hle ((open_height _).mem_nhds (hb n)))
    obtain ⟨r, A, hr, _, _, hm, hs, he⟩ := G.select f p (fun i ↦ (hp i).1)
      (fun i ↦ (hp i).2) _ hT
    refine ⟨r, fun n ↦ (hr n).1, converges ?_ ?_⟩
    · intro s hs'
      exact ((tendsto_order.mp hl).1 s hs').mono fun n h ↦ h.trans (hr n).2
    intro z hz
    have hz' : z ∉ limSet f p := by
      intro h
      obtain ⟨y, hy, hy'⟩ := ((show ∀ᶠ y in (f : Filter (X G)), z ∈ p y from h).and
        (show ∀ᶠ y in (f : Filter (X G)), z ∉ y.E from hle ((open_miss _).mem_nhds hz))).exists
      unfold p at hy
      split at hy
      · exact hy' hy
      exact hy.elim
    obtain ⟨m, h⟩ := not_forall.mp (mt (he z).mp hz')
    filter_upwards [eventually_ge_atTop m] with n hn he'
    have eq : p (r n) = (r n).E := ite_eq_left ((ht.monotone (Nat.zero_le _)).trans_lt (hr n).2)
    exact h (hm hn (hs n (eq.symm ▸ he')))


/-- A label with empty strict profile at the specified height. -/
def peak (G : Grid R) (t : ℚ) : X G :=
  label (strict_empty G t) (strict_empty G t).wide.bound.choose_spec

/-- A sequence of such labels escaping every bounded height interval. -/
def peaks (G : Grid R) (n : ℕ) := peak G n

theorem all_limits (x : X G) : Tendsto (peaks G) atTop (𝓝 x) := by
  refine converges ?_ ?_
  · intro t _
    exact (tendsto_natCast_atTop_atTop (R := ℚ)).eventually (eventually_gt_atTop t)
  intro z _
  filter_upwards [(tendsto_natCast_atTop_atTop (R := ℚ)).eventually
    (eventually_gt_atTop z.1.1)] with n hn hz
  exact hn.not_ge (X.bounds (peaks G n) |>.2.2 z hz).1

instance : Nonempty (X G) := ⟨peak G 0⟩

instance : PreirreducibleSpace (X G) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨n, hn, hn'⟩ := (((all_limits x).eventually (hu.eventually_mem hx)).and
      ((all_limits y).eventually (hv.eventually_mem hy))).exists
    exact ⟨peaks G n, trivial, hn, hn'⟩

theorem not_sober (G : Grid R) : ¬SoberSpace (X G) := by
  intro h
  have hi : IsIrreducible (univ : Set (X G)) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hi isClosed_univ
  obtain ⟨t, ht⟩ := exists_gt x.ht
  have hle : peak G t ≤ x := spec_iff.mp (specLE_iff_specializes.mpr (hx.specializes trivial))
  exact ht.not_ge (X.hmono hle)

theorem not_baire (G : Grid R) : ¬BaireSpace (X G) := by
  intro h
  have hd (n : ℕ) : Dense {x : X G | (n : ℚ) < x.ht} := by
    obtain ⟨t, ht⟩ := exists_gt (n : ℚ)
    exact (open_height n).dense ⟨peak G t, ht⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen (fun n : ℕ ↦ open_height n) hd).nonempty
  obtain ⟨n, hn⟩ := exists_nat_gt x.ht
  exact hn.not_ge (show (n : ℚ) < x.ht from mem_iInter.mp hx n).le

/-- The target result of the profile construction. -/
def Example : Prop := ∃ (Y : Type) (_ : TopologicalSpace Y),
    DSpace Y ∧ ScottTopologySpace Y ∧ LocallyCompactSpace Y ∧ FrechetUrysohnSpace Y ∧
    SequentialSpace Y ∧ (∃ u : ℕ → Y, ∀ y, Tendsto u atTop (𝓝 y)) ∧
    ¬BaireSpace Y ∧ ¬SoberSpace Y

theorem Grid.example_of_grid (G : Grid R) : Example :=
  ⟨X G, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ⟨peaks G, all_limits⟩, not_baire G, not_sober G⟩

end TopologyByExample.SequentialScott.Tokens
