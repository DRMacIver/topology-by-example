from topology_by_example.frontier import load_sources
import yaml
pb = load_sources().pibase
raw = yaml.safe_load(open("data/sources/pi-base/traits.yaml"))
for s, p in [("S000076","P000064"),("S000118","P000028"),("S000217","P000019")]:
    rows = [t for t in raw if t["space"]==s and t["property"]==p]
    d = pb.deduce(s)
    print(s, pb.spaces[s].name, "|", p, pb.properties[p].name, "| rows in traits.yaml:", len(rows), "| asserted:", len(pb.asserted(s)), "| deduced total:", len(d.values), "| value:", d.values.get(p), "| ok:", d.ok)
